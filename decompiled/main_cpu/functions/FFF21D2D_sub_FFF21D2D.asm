; ============================================================================
; Function: sub_FFF21D2D
; Address:  0xFFF21D2D - 0xFFF21D5D (size=48 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF39EE5 (sub_FFF39EE5) [Code_Near_Call]
; ============================================================================

sub_FFF21D2D:
  ; XREF IN: 0xFFF7F324(Data_Offset)
  FFF21D2D  6611              mov.l   #1, r1
  FFF21D2F  0B                bra.s   loc_FFF21D32  ; XREF OUT: 0xFFF21D32:loc_FFF21D32
loc_FFF21D30:
  ; XREF IN: 0xFFF7F32C(Data_Offset)
  FFF21D30  6601              mov.l   #0, r1
loc_FFF21D32:
  ; XREF IN: 0xFFF21D2F(Code_Near_Jump)
  FFF21D32  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF21D38  5A453E01          movu.b  13Eh[r4], r5
  FFF21D3C  6105              cmp     #0, r5
  FFF21D3E  2018              beq.b   loc_FFF21D56  ; XREF OUT: 0xFFF21D56:loc_FFF21D56
  FFF21D40  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF21D46  FB42C0D50000      mov.l   #byte_D5C0, r4  ; XREF OUT: 0x0000D5C0:byte_D5C0
  FFF21D4C  7C01              btst    #0, r1
  FFF21D4E  FCF15231          bmgeu   #4, 31h[r5].b
  FFF21D52  F84401            mov.b   #1, [r4]
  FFF21D55  0D                bra.s   loc_FFF21D5A  ; XREF OUT: 0xFFF21D5A:loc_FFF21D5A
loc_FFF21D56:
  ; XREF IN: 0xFFF21D3E(Code_Near_Jump)
  FFF21D56  058F8101          bsr.a   sub_FFF39EE5  ; XREF OUT: 0xFFF39EE5:sub_FFF39EE5
loc_FFF21D5A:
  ; XREF IN: 0xFFF21D55(Code_Near_Jump)
  FFF21D5A  6601              mov.l   #0, r1
  FFF21D5C  02                rts
