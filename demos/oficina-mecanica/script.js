// Demo sem destino de mensagens por padrão. Configure o número abaixo antes de publicar.
const WHATSAPP_NUMBER = ""; // Exemplo: 5511999999999 (DDI + DDD + número, somente dígitos)

const menuButton = document.querySelector(".menu-toggle");
const navigation = document.querySelector("#primary-nav");
const form = document.querySelector("#contact-form");
const status = document.querySelector("#form-status");

menuButton?.addEventListener("click", () => {
  const isOpen = menuButton.getAttribute("aria-expanded") === "true";
  menuButton.setAttribute("aria-expanded", String(!isOpen));
  navigation?.classList.toggle("is-open", !isOpen);
  menuButton.querySelector(".sr-only").textContent = isOpen ? "Abrir menu" : "Fechar menu";
});

navigation?.querySelectorAll("a").forEach((link) => {
  link.addEventListener("click", () => {
    navigation.classList.remove("is-open");
    menuButton?.setAttribute("aria-expanded", "false");
    const label = menuButton?.querySelector(".sr-only");
    if (label) label.textContent = "Abrir menu";
  });
});

form?.addEventListener("submit", (event) => {
  event.preventDefault();
  if (!form.reportValidity()) return;

  const fields = new FormData(form);
  const request = [
    `Olá! Meu nome é ${fields.get("name")}.`,
    `Veículo: ${fields.get("vehicle")}.`,
    `WhatsApp para retorno: ${fields.get("phone")}.`,
    `Preciso de ajuda com: ${fields.get("message")}`,
  ].join("\n");

  if (!/^\d{12,13}$/.test(WHATSAPP_NUMBER)) {
    status.textContent = "Demonstração: configure o número do WhatsApp em script.js para ativar o envio. Seu pedido ainda não foi enviado.";
    return;
  }

  const url = `https://wa.me/${WHATSAPP_NUMBER}?text=${encodeURIComponent(request)}`;
  window.open(url, "_blank", "noopener,noreferrer");
  status.textContent = "Seu pedido foi preparado no WhatsApp. Revise a mensagem e toque em enviar.";
});

document.querySelector("#year").textContent = new Date().getFullYear();

