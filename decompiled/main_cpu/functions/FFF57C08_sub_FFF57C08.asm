; ============================================================================
; Function: sub_FFF57C08
; Address:  0xFFF57C08 - 0xFFF57C19 (size=17 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5BC9D (sub_FFF5BC41) [Code_Near_Call]
;   <- 0xFFF5C12C (sub_FFF5C10A) [Code_Near_Call]
;   <- 0xFFF5C9AD (sub_FFF5C7D2) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1B31B (sub_FFF1B31B) [Code_Near_Call]
; ============================================================================

sub_FFF57C08:
  ; XREF IN: 0xFFF5BC9D(Code_Near_Call), 0xFFF5C12C(Code_Near_Call), 0xFFF5C9AD(Code_Near_Call)
  FFF57C08  051337FC          bsr.a   sub_FFF1B31B  ; XREF OUT: 0xFFF1B31B:sub_FFF1B31B
  FFF57C0C  6111              cmp     #1, r1
  FFF57C0E  14                beq.s   loc_FFF57C12  ; XREF OUT: 0xFFF57C12:loc_FFF57C12
  FFF57C0F  6131              cmp     #3, r1
  FFF57C11  1D                bne.s   loc_FFF57C16  ; XREF OUT: 0xFFF57C16:loc_FFF57C16
loc_FFF57C12:
  ; XREF IN: 0xFFF57C0E(Code_Near_Jump)
  FFF57C12  FB16FF            mov.l   #-1, r1
  FFF57C15  02                rts
loc_FFF57C16:
  ; XREF IN: 0xFFF57C11(Code_Near_Jump)
  FFF57C16  6611              mov.l   #1, r1
  FFF57C18  02                rts
