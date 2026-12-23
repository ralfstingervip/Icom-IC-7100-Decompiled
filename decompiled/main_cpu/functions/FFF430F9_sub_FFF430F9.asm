; ============================================================================
; Function: sub_FFF430F9
; Address:  0xFFF430F9 - 0xFFF4311E (size=37 bytes, chunks=1)
; Callers (14):
;   <- 0xFFF0E36F (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E387 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E3AD (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF1CCD0 (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF1CCFE (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF291EC (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF29218 (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF2922B (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF29269 (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF43065 (sub_FFF4303D) [Code_Near_Call]
;   <- 0xFFF4307F (sub_FFF4306A) [Code_Near_Call]
;   <- 0xFFF430DC (sub_FFF430BC) [Code_Near_Call]
;   <- 0xFFF4E5BF (sub_FFF4E5B0) [Code_Near_Call]
;   <- 0xFFF4E5E1 (sub_FFF4E5D2) [Code_Near_Call]
; ============================================================================

sub_FFF430F9:
  ; XREF IN: 0xFFF0E36F(Code_Near_Call), 0xFFF0E387(Code_Near_Call), 0xFFF0E3AD(Code_Near_Call), 0xFFF1CCD0(Code_Near_Call), 0xFFF1CCFE(Code_Near_Call), 0xFFF291EC(Code_Near_Call), 0xFFF29218(Code_Near_Call), 0xFFF2922B(Code_Near_Call), ... (+6)
  FFF430F9  6040              sub     #4, sp
  FFF430FB  7FB8              clrpsw  i
loc_FFF430FD:
  ; XREF IN: 0xFFF43102(Code_Near_Jump)
  FFF430FD  FD6A05            mvfc    psw, r5
  FFF43100  7D05              btst    #10h, r5
  FFF43102  21FB              bne.b   loc_FFF430FD  ; XREF OUT: 0xFFF430FD:loc_FFF430FD
  FFF43104  FB3E708108        mov.l   #byte_88170, r3  ; XREF OUT: 0x00088170:byte_88170
  FFF43109  FB2E908108        mov.l   #byte_88190, r2  ; XREF OUT: 0x00088190:byte_88190
  FFF4310E  F039              bclr    #1, [r3].b
  FFF43110  B924              movu.w  8[r2], r4
  FFF43112  D304              mov.w   r4, 4+var_4[sp]
  FFF43114  6014              sub     #1, r4
  FFF43116  90AC              mov.w   r4, 6[r2]
  FFF43118  F031              bset    #1, [r3].b
  FFF4311A  7FA8              setpsw  i
  FFF4311C  6701              rtsd    #1
