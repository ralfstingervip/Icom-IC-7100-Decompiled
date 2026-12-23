; ============================================================================
; Function: sub_FFF42F80
; Address:  0xFFF42F80 - 0xFFF42FC7 (size=71 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B7BC (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF42F80:
  ; XREF IN: 0xFFF1B7BC(Code_Near_Call)
  FFF42F80  7FB8              clrpsw  i
loc_FFF42F82:
  ; XREF IN: 0xFFF42F87(Code_Near_Jump)
  FFF42F82  FD6A05            mvfc    psw, r5
  FFF42F85  7D05              btst    #10h, r5
  FFF42F87  21FB              bne.b   loc_FFF42F82  ; XREF OUT: 0xFFF42F82:loc_FFF42F82
  FFF42F89  FB5E908108        mov.l   #byte_88190, r5  ; XREF OUT: 0x00088190:byte_88190
  FFF42F8E  6604              mov.l   #0, r4
  FFF42F90  FB2E708108        mov.l   #byte_88170, r2  ; XREF OUT: 0x00088170:byte_88170
  FFF42F95  FB3E007008        mov.l   #ICU_IR_BASE, r3  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF42F9A  F85429            mov.b   #29h, [r5] ; ')'
  FFF42F9D  805C              mov.b   r4, 1[r5]
  FFF42F9F  80D4              mov.b   r4, 2[r5]
  FFF42FA1  8154              mov.b   r4, 4[r5]
  FFF42FA3  90DC              mov.w   r4, 6[r5]
  FFF42FA5  F95904FF0B        mov.w   #0BFFh, 8[r5]
  FFF42FAA  F12901            bclr    #1, 1[r2].b
  FFF42FAD  F13891            bclr    #0, 91h[r3].b
  FFF42FB0  F2311202          bset    #1, 212h[r3].b
  FFF42FB4  5A355A03          movu.b  35Ah[r3], r5
  FFF42FB8  7625F800          and     #0F8h, r5
  FFF42FBC  7805              bset    #0, r5
  FFF42FBE  CB355A03          mov.b   r5, 35Ah[r3]
  FFF42FC2  F021              bset    #1, [r2].b
  FFF42FC4  7FA8              setpsw  i
  FFF42FC6  02                rts
