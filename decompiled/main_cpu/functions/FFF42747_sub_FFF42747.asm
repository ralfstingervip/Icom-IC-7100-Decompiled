; ============================================================================
; Function: sub_FFF42747
; Address:  0xFFF42747 - 0xFFF42760 (size=25 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4267E (sub_FFF4265D) [Code_Near_Jump]
;   <- 0xFFF426EF (sub_FFF426DA) [Code_Near_Call]
;   <- 0xFFF42746 (sub_FFF42629) [Code_Near_Jump]
;   <- 0xFFF4291F (sub_FFF42830) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1763A (sub_FFF1763A) [Code_Near_Call]
;   -> 0xFFF3F511 (sub_FFF3F511) [Code_Near_Call]
; ============================================================================

sub_FFF42747:
  ; XREF IN: 0xFFF4267E(Code_Near_Jump), 0xFFF426EF(Code_Near_Call), 0xFFF4291F(Code_Near_Call)
  FFF42747  6601              mov.l   #0, r1
  FFF42749  05F14EFD          bsr.a   sub_FFF1763A  ; XREF OUT: 0xFFF1763A:sub_FFF1763A
loc_FFF4274D:
  ; XREF IN: 0xFFF42746(Code_Near_Jump)
  FFF4274D  05C4CDFF          bsr.a   sub_FFF3F511  ; XREF OUT: 0xFFF3F511:sub_FFF3F511
  FFF42751  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF42757  5845              movu.b  [r4], r5
  FFF42759  7635F000          or      #0F0h, r5
  FFF4275D  C345              mov.b   r5, [r4]
  FFF4275F  02                rts
