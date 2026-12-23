; ============================================================================
; Function: sub_FFF24FE3
; Address:  0xFFF24FE3 - 0xFFF2501F (size=60 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF1C022 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1C296 (sub_FFF1C280) [Code_Near_Call]
;   <- 0xFFF1CE59 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28E62 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F94 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290F1 (sub_FFF28FBC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
;   -> 0xFFF288CC (sub_FFF288CC) [Code_Near_Call]
; ============================================================================

sub_FFF24FE3:
  ; XREF IN: 0xFFF1C022(Code_Near_Call), 0xFFF1C296(Code_Near_Call), 0xFFF1CE59(Code_Near_Call), 0xFFF28E62(Code_Near_Call), 0xFFF28F94(Code_Near_Call), 0xFFF290F1(Code_Near_Call)
  FFF24FE3  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF24FE9  F454              btst    #4, [r5].b
  FFF24FEB  16                beq.s   loc_FFF24FF1  ; XREF OUT: 0xFFF24FF1:loc_FFF24FF1
  FFF24FEC  F450              btst    #0, [r5].b
  FFF24FEE  1B                bne.s   loc_FFF24FF1  ; XREF OUT: 0xFFF24FF1:loc_FFF24FF1
  FFF24FEF  2E03              bra.b   loc_FFF24FF2  ; XREF OUT: 0xFFF24FF2:loc_FFF24FF2
loc_FFF24FF1:
  ; XREF IN: 0xFFF24FEB(Code_Near_Jump), 0xFFF24FEE(Code_Near_Jump)
  FFF24FF1  02                rts
loc_FFF24FF2:
  ; XREF IN: 0xFFF24FEF(Code_Near_Jump)
  FFF24FF2  058B71FE          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF24FF6  FB42C68A0000      mov.l   #byte_8AC6, r4  ; XREF OUT: 0x00008AC6:byte_8AC6
  FFF24FFC  5845              movu.b  [r4], r5
  FFF24FFE  6115              cmp     #1, r5
  FFF25000  1B                bne.s   loc_FFF25003  ; XREF OUT: 0xFFF25003:loc_FFF25003
  FFF25001  6601              mov.l   #0, r1
loc_FFF25003:
  ; XREF IN: 0xFFF25000(Code_Near_Jump)
  FFF25003  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF25009  F04C              bclr    #4, [r4].b
  FFF2500B  39C138            bsr.w   sub_FFF288CC  ; XREF OUT: 0xFFF288CC:sub_FFF288CC
  FFF2500E  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF25014  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF2501A  F040              bset    #0, [r4].b
  FFF2501C  F054              bset    #4, [r5].b
  FFF2501E  02                rts
