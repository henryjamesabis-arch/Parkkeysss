import 'dart:io';

import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';

import 'util.dart';

/// Same look as the app (liquid glass): soft sky-to-neutral page, a frosted translucent card with a thin
/// white rim and a soft shadow, and a calm green code pill. (Gmail ignores backdrop-filter, so the
/// "glass" is made with translucent white layers; Outlook gets the solid colours as a fallback.)
String _html(String code, String title, String line) => '''<!doctype html><html><body style="margin:0;background:#c5d2d6;font-family:Segoe UI,Helvetica,Arial,sans-serif">
<table role="presentation" width="100%" cellspacing="0" cellpadding="0" bgcolor="#c5d2d6" style="background:#c5d2d6;background-image:linear-gradient(180deg,#8fb0cb 0%,#c5d2d6 48%,#a9b5b4 100%)"><tr><td align="center" style="padding:32px 14px">
<table role="presentation" width="460" cellspacing="0" cellpadding="0" style="max-width:460px;width:100%;background:#f6f9f9;background-image:linear-gradient(135deg,rgba(255,255,255,0.92),rgba(255,255,255,0.66));border:1px solid rgba(255,255,255,0.95);border-radius:26px;box-shadow:0 18px 40px rgba(31,58,61,0.22)">
<tr><td style="padding:22px 28px 0">
<table role="presentation" cellspacing="0" cellpadding="0" width="100%"><tr>
<td width="44" valign="middle"><div style="width:34px;height:34px;line-height:34px;border-radius:17px;background:#2f6b57;color:#ffffff;text-align:center;font-weight:800;font-size:16px">P</div></td>
<td valign="middle" style="color:#1f2b2d;font-weight:800;font-size:17px">Park Keys</td>
<td align="right" valign="middle"><span style="display:inline-block;background:rgba(47,107,87,0.14);color:#2f6b57;font-size:12px;font-weight:700;padding:5px 12px;border-radius:14px">Secure code</span></td>
</tr></table></td></tr>
<tr><td style="padding:26px 28px 0;color:#1f2b2d;font-size:26px;font-weight:800;letter-spacing:-0.5px">$title</td></tr>
<tr><td style="padding:8px 28px 0;color:#53646a;font-size:14px;line-height:1.55">$line</td></tr>
<tr><td align="center" style="padding:26px 28px">
<div style="display:inline-block;background:#2f6b57;background-image:linear-gradient(135deg,#2f6b57,#3e8a70);border:1px solid rgba(255,255,255,0.6);border-radius:18px;box-shadow:0 12px 26px rgba(31,58,61,0.28);padding:16px 28px;color:#ffffff;font-size:34px;font-weight:800;letter-spacing:10px">$code</div></td></tr>
<tr><td style="padding:0 28px 26px;color:#53646a;font-size:12px;line-height:1.55">This code expires in 10 minutes. If you did not ask for it, you can safely ignore this email.</td></tr>
</table>
<div style="padding-top:16px;color:#3c4b50;font-size:12px">Park Keys · Fair. Simple. Organized.</div>
</td></tr></table></body></html>''';

/// Sends the code through Gmail (App Password). Never throws: a mail problem must not crash a request.
/// Call it WITHOUT await so the API answers instantly while Gmail does its work.
Future<void> sendCodeEmail(String to, String code, String purpose) async {
  final login = purpose == 'login';
  final reset = purpose == 'reset';
  final subject = reset
      ? 'Your Park Keys password reset code'
      : (login ? 'Your Park Keys login code' : 'Your Park Keys verification code');
  final title = reset ? 'Reset your password' : (login ? 'Log in to Park Keys' : 'Verify your email');
  final line = reset
      ? 'Enter this code in the app to choose a new password. If you did not ask to reset it, ignore this email: your password stays the same.'
      : (login ? 'Enter this code to finish logging in.' : 'Enter this code to finish creating your account.');

  if (Config.smtpUser.isEmpty || Config.smtpPass.isEmpty) {
    stdout.writeln('[Park Keys] SMTP not set. Code for $to ($purpose): $code');
    return;
  }
  try {
    final server = gmail(Config.smtpUser, Config.smtpPass);
    final message = Message()
      ..from = Address(Config.smtpUser, Config.mailName)
      ..recipients.add(to)
      ..subject = subject
      ..text = '$title\n\nYour code: $code\n\n$line\nIt expires in 10 minutes.'
      ..html = _html(code, title, line);
    await send(message, server);
    stdout.writeln('[Park Keys] Code email sent to $to');
  } catch (e) {
    stderr.writeln('[Park Keys] EMAIL FAILED to $to: $e');
  }
}
