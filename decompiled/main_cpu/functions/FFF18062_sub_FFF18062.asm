; ============================================================================
; Function: sub_FFF18062
; Address:  0xFFF18062 - 0xFFF18082 (size=32 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1BC9C (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF3CC9F (sub_FFF3CC9F) [Code_Near_Jump]
;   <- 0xFFF4354E (sub_FFF43542) [Code_Near_Call]
; ============================================================================

sub_FFF18062:
  ; XREF IN: 0xFFF1BC9C(Code_Near_Call), 0xFFF3CC9F(Code_Near_Jump), 0xFFF4354E(Code_Near_Call)
  FFF18062  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF18068  5A554C01          movu.b  14Ch[r5], r5
  FFF1806C  FB32D02C0000      mov.l   #byte_2CD0, r3  ; XREF OUT: 0x00002CD0:byte_2CD0
  FFF18072  06CC35            mul     [r3].uw, r5
  FFF18075  FD74950A          divu    #0Ah, r5
  FFF18079  FB42D22C0000      mov.l   #byte_2CD2, r4  ; XREF OUT: 0x00002CD2:byte_2CD2
  FFF1807F  D345              mov.w   r5, [r4]
  FFF18081  02                rts
