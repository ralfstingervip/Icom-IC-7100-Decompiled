; ============================================================================
; Function: sub_FFF6F253
; Address:  0xFFF6F253 - 0xFFF6F26B (size=24 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF0C1DF (sub_FFF0C1C0) [Code_Near_Call]
;   <- 0xFFF0C2FA (sub_FFF0C2E8) [Code_Near_Call]
;   <- 0xFFF0C3EB (sub_FFF0C3B9) [Code_Near_Call]
;   <- 0xFFF0D7CA (sub_FFF0D799) [Code_Near_Call]
;   <- 0xFFF0D867 (sub_FFF0D83B) [Code_Near_Call]
;   <- 0xFFF1CC66 (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF29193 (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF6A652 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A742 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6EFCD (sub_FFF6EF1D) [Code_Near_Call]
;   <- 0xFFF6EFF3 (sub_FFF6EF1D) [Code_Near_Call]
;   <- 0xFFF6F011 (sub_FFF6EF1D) [Code_Near_Call]
;   <- 0xFFF6F166 (sub_FFF6F164) [Code_Near_Call]
; ============================================================================

sub_FFF6F253:
  ; XREF IN: 0xFFF0C1DF(Code_Near_Call), 0xFFF0C2FA(Code_Near_Call), 0xFFF0C3EB(Code_Near_Call), 0xFFF0D7CA(Code_Near_Call), 0xFFF0D867(Code_Near_Call), 0xFFF1CC66(Code_Near_Call), 0xFFF29193(Code_Near_Call), 0xFFF6A652(Code_Near_Call), ... (+5)
  FFF6F253  5B11              movu.b  r1, r1
  FFF6F255  FB4291270100      mov.l   #byte_12791, r4  ; XREF OUT: 0x00012791:byte_12791
  FFF6F25B  6101              cmp     #0, r1
  FFF6F25D  15                beq.s   loc_FFF6F262  ; XREF OUT: 0xFFF6F262:loc_FFF6F262
  FFF6F25E  F84402            mov.b   #2, [r4]
  FFF6F261  02                rts
loc_FFF6F262:
  ; XREF IN: 0xFFF6F25D(Code_Near_Jump)
  FFF6F262  5845              movu.b  [r4], r5
  FFF6F264  6105              cmp     #0, r5
  FFF6F266  1C                bne.s   loc_FFF6F26A  ; XREF OUT: 0xFFF6F26A:loc_FFF6F26A
  FFF6F267  F84401            mov.b   #1, [r4]
loc_FFF6F26A:
  ; XREF IN: 0xFFF6F266(Code_Near_Jump)
  FFF6F26A  02                rts
