; ============================================================================
; Function: sub_FFF1ED5E
; Address:  0xFFF1ED5E - 0xFFF1ED86 (size=40 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF0B049 (sub_FFF0B045) [Code_Near_Call]
;   <- 0xFFF12A42 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF13066 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF1EDB0 (sub_FFF1EDB0) [Code_Near_Call]
;   <- 0xFFF25D10 (sub_FFF25D0C) [Code_Near_Call]
; ============================================================================

sub_FFF1ED5E:
  ; XREF IN: 0xFFF0B049(Code_Near_Call), 0xFFF12A42(Code_Near_Call), 0xFFF13066(Code_Near_Call), 0xFFF1EDB0(Code_Near_Call), 0xFFF25D10(Code_Near_Call)
  FFF1ED5E  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF1ED64  5A45B105          movu.b  5B1h[r4], r5
  FFF1ED68  6105              cmp     #0, r5
  FFF1ED6A  200E              beq.b   loc_FFF1ED78  ; XREF OUT: 0xFFF1ED78:loc_FFF1ED78
  FFF1ED6C  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF1ED72  5A455F09          movu.b  95Fh[r4], r5
  FFF1ED76  2E0D              bra.b   loc_FFF1ED83  ; XREF OUT: 0xFFF1ED83:loc_FFF1ED83
loc_FFF1ED78:
  ; XREF IN: 0xFFF1ED6A(Code_Near_Jump)
  FFF1ED78  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1ED7E  F450              btst    #0, [r5].b
  FFF1ED80  FCDB52            scgeu.l r5
loc_FFF1ED83:
  ; XREF IN: 0xFFF1ED76(Code_Near_Jump)
  FFF1ED83  EF51              mov.l   r5, r1
  FFF1ED85  02                rts
