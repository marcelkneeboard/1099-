codeunit 50450 "GenJnl Post Line Notifier"
{
    // ↓ This attribute & signature should be the one VS Code generated for YOUR runtime.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnAfterPostGenJnlLine', '', false, false)]
    local procedure OnAfterPostGenJnlLine( /* keep ALL generated params unchanged */ )
    var
        Notif: Notification;
        GenLine: Record "Gen. Journal Line"; // Remove if your event already has it
    begin
        if not GuiAllowed then
            exit;

        // If your event already includes "Gen. Journal Line", use that variable directly.
        // Otherwise, you can look up context from other params (e.g., G/L Entry, GL Register).
        // Example when you DO have the line record in params:
        // Notif.Message := StrSubstNo(
        //   'Posted Gen. Journal Line %1 (Doc. %2 %3, Account %4, Amount %5).',
        //   GenJnlLine."Line No.", Format(GenJnlLine."Document Type"),
        //   GenJnlLine."Document No.", GenJnlLine."Account No.", GenJnlLine.Amount);

        // Minimal, always-safe message if you’re unsure which params you have:
        Notif.Message := 'A general journal line has been posted.';
        Notif.Scope := NotificationScope::LocalScope;
        Notif.Send();
    end;
}