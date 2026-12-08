package br.edu.ifms.robotica.util;

import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.Properties;

import javax.mail.Authenticator;
import javax.mail.Message;
import javax.mail.MessagingException;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeBodyPart;
import javax.mail.internet.MimeMessage;
import javax.mail.internet.MimeMultipart;

public class EmailService {
    private final Properties cfg = new Properties();

    public EmailService() {
        try (InputStream in = getClass().getClassLoader().getResourceAsStream("email.properties")) {
            if (in != null) {
                cfg.load(in);
            }
        } catch (Exception e) {
            throw new IllegalStateException("Não foi possível carregar email.properties", e);
        }
    }

    public String baseUrl() {
        return valor("APP_BASE_URL", "app.baseUrl", "http://localhost:8080/portal-robotica");
    }

    public void enviarRedefinicao(String destino, String link) throws MessagingException {
        String host = valor("MAIL_HOST", "mail.host", null);
        String usuario = valor("MAIL_USERNAME", "mail.username", null);
        String senha = valor("MAIL_PASSWORD", "mail.password", null);
        if (host == null || usuario == null || senha == null) {
            throw new MessagingException("SMTP não configurado.");
        }

        Properties smtp = new Properties();
        smtp.put("mail.smtp.host", host);
        smtp.put("mail.smtp.port", valor("MAIL_PORT", "mail.port", "587"));
        smtp.put("mail.smtp.auth", "true");
        smtp.put("mail.smtp.starttls.enable", valor("MAIL_STARTTLS", "mail.starttls", "true"));

        Session session = Session.getInstance(smtp, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(usuario, senha);
            }
        });

        MimeMessage message = new MimeMessage(session);
        message.setFrom(new InternetAddress(valor("MAIL_FROM", "mail.from", "nao-responda@portal-robotica.local")));
        message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(destino));
        message.setSubject("Redefinição de senha - Portal de Robótica IFMS", StandardCharsets.UTF_8.name());

        MimeBodyPart texto = new MimeBodyPart();
        texto.setText(textoRedefinicao(link), StandardCharsets.UTF_8.name());

        MimeBodyPart html = new MimeBodyPart();
        html.setContent(htmlRedefinicao(link), "text/html; charset=UTF-8");

        MimeMultipart alternativas = new MimeMultipart("alternative");
        alternativas.addBodyPart(texto);
        alternativas.addBodyPart(html);
        message.setContent(alternativas);
        message.setSentDate(new java.util.Date());

        Transport.send(message);
    }

    private String textoRedefinicao(String link) {
        return "Portal de Robótica IFMS\n\n"
                + "Redefinição de senha\n\n"
                + "Recebemos uma solicitação para redefinir a senha da sua conta.\n"
                + "Use o link abaixo em até 30 minutos:\n\n"
                + link + "\n\n"
                + "Se você não solicitou esta alteração, ignore esta mensagem.\n"
                + "Instituto Federal de Mato Grosso do Sul - Campus Campo Grande";
    }

    private String htmlRedefinicao(String link) {
        String urlSegura = escaparHtml(link);
        return "<!doctype html>"
                + "<html lang=\"pt-BR\"><head><meta charset=\"UTF-8\"></head>"
                + "<body style=\"margin:0;padding:0;background-color:#f4f6f5;font-family:Arial,Helvetica,sans-serif;color:#212529;\">"
                + "<table role=\"presentation\" width=\"100%\" cellspacing=\"0\" cellpadding=\"0\" border=\"0\" style=\"background-color:#f4f6f5;padding:32px 12px;\"><tr><td align=\"center\">"
                + "<table role=\"presentation\" width=\"100%\" cellspacing=\"0\" cellpadding=\"0\" border=\"0\" style=\"max-width:600px;background-color:#ffffff;border:1px solid #e3e6e8;border-radius:10px;overflow:hidden;\">"
                + "<tr><td style=\"background-color:#32A041;padding:24px 32px;color:#ffffff;\">"
                + "<div style=\"font-size:13px;line-height:20px;letter-spacing:1px;text-transform:uppercase;opacity:.95;\">IFMS · Campus Campo Grande</div>"
                + "<div style=\"font-size:22px;line-height:30px;font-weight:bold;margin-top:5px;\">Portal de Robótica</div>"
                + "</td></tr>"
                + "<tr><td style=\"padding:32px;\">"
                + "<h1 style=\"margin:0 0 16px;font-size:24px;line-height:32px;color:#212529;font-weight:700;\">Redefinição de senha</h1>"
                + "<p style=\"margin:0 0 20px;font-size:16px;line-height:25px;color:#495057;\">Recebemos uma solicitação para redefinir a senha da sua conta no Portal de Robótica IFMS.</p>"
                + "<p style=\"margin:0 0 24px;font-size:15px;line-height:23px;color:#495057;\">Clique no botão abaixo para escolher uma nova senha. Por segurança, o link expira em <strong>30 minutos</strong> e só pode ser usado uma vez.</p>"
                + "<table role=\"presentation\" cellspacing=\"0\" cellpadding=\"0\" border=\"0\" style=\"margin:0 0 24px;\"><tr><td align=\"center\" bgcolor=\"#32A041\" style=\"border-radius:6px;\">"
                + "<a href=\"" + urlSegura + "\" style=\"display:inline-block;padding:14px 24px;border:1px solid #32A041;border-radius:6px;color:#ffffff;text-decoration:none;font-size:16px;line-height:20px;font-weight:bold;\">Redefinir minha senha</a>"
                + "</td></tr></table>"
                + "<p style=\"margin:0 0 8px;font-size:13px;line-height:20px;color:#6c757d;\">Se o botão não funcionar, copie e cole este endereço no navegador:</p>"
                + "<p style=\"margin:0 0 24px;font-size:13px;line-height:20px;word-break:break-all;\"><a href=\"" + urlSegura + "\" style=\"color:#217a30;\">" + urlSegura + "</a></p>"
                + "<div style=\"height:1px;background-color:#e9ecef;margin:0 0 20px;\"></div>"
                + "<p style=\"margin:0;font-size:14px;line-height:22px;color:#6c757d;\">Se você não solicitou a redefinição, ignore esta mensagem. Sua senha não será alterada.</p>"
                + "</td></tr>"
                + "<tr><td style=\"padding:18px 32px;background-color:#f8f9fa;border-top:1px solid #e9ecef;text-align:center;font-size:12px;line-height:19px;color:#6c757d;\">Instituto Federal de Mato Grosso do Sul<br>Campus Campo Grande · Laboratório de Robótica</td></tr>"
                + "</table></td></tr></table></body></html>";
    }

    private String escaparHtml(String valor) {
        return valor.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }

    private String valor(String env, String key, String padrao) {
        String valor = System.getenv(env);
        if (valor == null || valor.isBlank()) {
            valor = cfg.getProperty(key);
        }
        return valor == null || valor.isBlank() ? padrao : valor.trim();
    }
}
