; ============================================================================
; Function: sub_FFF37EB3
; Address:  0xFFF37EB3 - 0xFFF37ED7 (size=36 bytes, chunks=1)
; ============================================================================

sub_FFF37EB3:
  ; XREF IN: 0xFFF801F8(Data_Offset)
  FFF37EB3  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF37EB9  5A455D01          movu.b  15Dh[r4], r5
  FFF37EBD  6125              cmp     #2, r5
  FFF37EBF  210C              bne.b   loc_FFF37ECB  ; XREF OUT: 0xFFF37ECB:loc_FFF37ECB
  FFF37EC1  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37EC7  F1478C            bset    #7, 8Ch[r4].b
  FFF37ECA  0A                bra.s   loc_FFF37ED4  ; XREF OUT: 0xFFF37ED4:loc_FFF37ED4
loc_FFF37ECB:
  ; XREF IN: 0xFFF37EBF(Code_Near_Jump)
  FFF37ECB  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37ED1  F14F8C            bclr    #7, 8Ch[r4].b
loc_FFF37ED4:
  ; XREF IN: 0xFFF37ECA(Code_Near_Jump)
  FFF37ED4  EF51              mov.l   r5, r1
  FFF37ED6  02                rts
