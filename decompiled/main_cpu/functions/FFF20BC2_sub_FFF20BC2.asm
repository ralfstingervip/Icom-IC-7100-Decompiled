; ============================================================================
; Function: sub_FFF20BC2
; Address:  0xFFF20BC2 - 0xFFF20C04 (size=66 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF20E56 (sub_FFF20E56) [Code_Near_Call]
; ============================================================================

sub_FFF20BC2:
  ; XREF IN: 0xFFF20B92(Data_Offset)
  FFF20BC2  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF20BC8  F446              btst    #6, [r4].b
  FFF20BCA  FCDB52            scgeu.l r5
  FFF20BCD  715200            add     #0, r5, r2
  FFF20BD0  2124              bne.b   loc_FFF20BF4  ; XREF OUT: 0xFFF20BF4:loc_FFF20BF4
  FFF20BD2  FB32BED30000      mov.l   #byte_D3BE, r3  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF20BD8  593549            movu.b  49h[r3], r5
  FFF20BDB  FD78C5C000        tst     #0C0h, r5
  FFF20BE0  2014              beq.b   loc_FFF20BF4  ; XREF OUT: 0xFFF20BF4:loc_FFF20BF4
  FFF20BE2  6601              mov.l   #0, r1
  FFF20BE4  397202            bsr.w   sub_FFF20E56  ; XREF OUT: 0xFFF20E56:sub_FFF20E56
  FFF20BE7  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF20BED  F446              btst    #6, [r4].b
  FFF20BEF  FCDB52            scgeu.l r5
  FFF20BF2  EF52              mov.l   r5, r2
loc_FFF20BF4:
  ; XREF IN: 0xFFF20BD0(Code_Near_Jump), 0xFFF20BE0(Code_Near_Jump)
  FFF20BF4  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF20BFA  F054              bset    #4, [r5].b
  FFF20BFC  7C02              btst    #0, r2
  FFF20BFE  FCF843            bmltu   #6, [r4].b
  FFF20C01  6641              mov.l   #4, r1
  FFF20C03  02                rts
