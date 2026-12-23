; ============================================================================
; Function: sub_FFF2BE69
; Address:  0xFFF2BE69 - 0xFFF2BE7B (size=18 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1C1AD (sub_FFF1C175) [Code_Near_Call]
;   <- 0xFFF2BE53 (sub_FFF2BE53) [Code_Near_Call]
;   <- 0xFFF2BE98 (sub_FFF2BE7B) [Code_Near_Jump]
; ============================================================================

sub_FFF2BE69:
  ; XREF IN: 0xFFF1C1AD(Code_Near_Call), 0xFFF2BE53(Code_Near_Call), 0xFFF2BE98(Code_Near_Jump)
  FFF2BE69  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2BE6F  595182            movu.b  82h[r5], r1
  FFF2BE72  595583            movu.b  83h[r5], r5
  FFF2BE75  6105              cmp     #0, r5
  FFF2BE77  1B                bne.s   loc_FFF2BE7A  ; XREF OUT: 0xFFF2BE7A:loc_FFF2BE7A
  FFF2BE78  6601              mov.l   #0, r1
loc_FFF2BE7A:
  ; XREF IN: 0xFFF2BE77(Code_Near_Jump)
  FFF2BE7A  02                rts
