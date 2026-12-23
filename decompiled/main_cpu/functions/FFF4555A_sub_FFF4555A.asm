; ============================================================================
; Function: sub_FFF4555A
; Address:  0xFFF4555A - 0xFFF455D8 (size=126 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B828 (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF4555A:
  ; XREF IN: 0xFFF1B828(Code_Near_Call)
  FFF4555A  FB2E007008        mov.l   #ICU_IR_BASE, r2  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF4555F  F22E0902          bclr    #6, 209h[r2].b
  FFF45563  F2280E53          bclr    #0, 530Eh[r2].b
  FFF45567  5A242E03          movu.b  32Eh[r2], r4
  FFF4556B  7624F800          and     #0F8h, r4
  FFF4556F  6534              or      #3, r4
  FFF45571  CB242E03          mov.b   r4, 32Eh[r2]
  FFF45575  5A252E53          movu.b  532Eh[r2], r5
  FFF45579  7625F300          and     #0F3h, r5
  FFF4557D  7835              bset    #3, r5
  FFF4557F  CB252E53          mov.b   r5, 532Eh[r2]
  FFF45583  FB5E07C008        mov.l   #byte_8C007, r5  ; XREF OUT: 0x0008C007:byte_8C007
  FFF45588  F15660            bset    #6, 60h[r5].b
loc_FFF4558B:
  ; XREF IN: 0xFFF4558E(Code_Near_Jump)
  FFF4558B  F55660            btst    #6, 60h[r5].b
  FFF4558E  20FD              beq.b   loc_FFF4558B  ; XREF OUT: 0xFFF4558B:loc_FFF4558B
  FFF45590  03                nop
  FFF45591  03                nop
  FFF45592  03                nop
  FFF45593  03                nop
  FFF45594  F1284E            bclr    #0, 4Eh[r2].b
  FFF45597  FB3EC08108        mov.l   #byte_881C0, r3  ; XREF OUT: 0x000881C0:byte_881C0
  FFF4559C  6605              mov.l   #0, r5
  FFF4559E  F2200E53          bset    #0, 530Eh[r2].b
  FFF455A2  F2260902          bset    #6, 209h[r2].b
  FFF455A6  F83409            mov.b   #9, [r3]
  FFF455A9  803D              mov.b   r5, 1[r3]
  FFF455AB  80B5              mov.b   r5, 2[r3]
  FFF455AD  3C3441            mov.b   #41h, 4[r3] ; 'A'
  FFF455B0  90BD              mov.w   r5, 6[r3]
  FFF455B2  FB5E708108        mov.l   #byte_88170, r5  ; XREF OUT: 0x00088170:byte_88170
  FFF455B7  F939046602        mov.w   #266h, 8[r3]
  FFF455BC  F15C01            bclr    #4, 1[r5].b
  FFF455BF  F128A1            bclr    #0, 0A1h[r2].b
  FFF455C2  5A256003          movu.b  360h[r2], r5
  FFF455C6  7625F800          and     #0F8h, r5
  FFF455CA  6535              or      #3, r5
  FFF455CC  CB256003          mov.b   r5, 360h[r2]
  FFF455D0  F2211402          bset    #1, 214h[r2].b
  FFF455D4  F13004            bset    #0, 4[r3].b
  FFF455D7  02                rts
