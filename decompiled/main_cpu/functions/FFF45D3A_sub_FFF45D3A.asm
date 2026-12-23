; ============================================================================
; Function: sub_FFF45D3A
; Address:  0xFFF45D3A - 0xFFF45D6D (size=59 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF459A5 (sub_FFF458BE) [Code_Near_Call]
;   <- 0xFFF45EFA (sub_FFF45EE3) [Code_Near_Call]
;   <- 0xFFF45F31 (sub_FFF45F0B) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF45D3A..0xFFF45D6D ---
sub_FFF45D3A:
  ; XREF IN: 0xFFF459A5(Code_Near_Call), 0xFFF45EFA(Code_Near_Call), 0xFFF45F31(Code_Near_Call)
  FFF45D3A  FB5E07C008        mov.l   #byte_8C007, r5  ; XREF OUT: 0x0008C007:byte_8C007
  FFF45D3F  F15B20            bclr    #3, 20h[r5].b
  FFF45D42  FB2272370000      mov.l   #byte_3772, r2  ; XREF OUT: 0x00003772:byte_3772
  FFF45D48  B82B              movu.w  2[r2], r3
  FFF45D4A  F82500            mov.w   #0, [r2]
  FFF45D4D  F9246401          mov.b   #1, 64h[r2]
  FFF45D51  7545FF            mov.l   #-1, r5
  FFF45D54  6103              cmp     #0, r3
  FFF45D56  2011              beq.b   loc_FFF45D67  ; XREF OUT: 0xFFF45D67:loc_FFF45D67
  FFF45D58  FB422DDC0000      mov.l   #byte_DC2D, r4  ; XREF OUT: 0x0000DC2D:byte_DC2D
  FFF45D5E  6013              sub     #1, r3
  FFF45D60  5845              movu.b  [r4], r5
  FFF45D62  902B              mov.w   r3, 2[r2]
  FFF45D64  F82501            mov.w   #1, [r2]
loc_FFF45D67:
  ; XREF IN: 0xFFF45D56(Code_Near_Jump)
  FFF45D67  C72565            mov.b   r5, 65h[r2]
  FFF45D6A  386EF8            bra.w   loc_FFF455D8  ; XREF OUT: 0xFFF455D8:loc_FFF455D8
; --- Chunk 0xFFF455D8..0xFFF455E0 ---
loc_FFF455D8:
  ; XREF IN: 0xFFF45D6A(Code_Near_Jump)
  FFF455D8  FB5E708108        mov.l   #byte_88170, r5  ; XREF OUT: 0x00088170:byte_88170
  FFF455DD  F054              bset    #4, [r5].b
  FFF455DF  02                rts
