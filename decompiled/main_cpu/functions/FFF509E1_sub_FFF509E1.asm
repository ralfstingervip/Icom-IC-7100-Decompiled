; ============================================================================
; Function: sub_FFF509E1
; Address:  0xFFF509E1 - 0xFFF50A3E (size=93 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B98E (sub_FFF3B96C) [Code_Near_Call]
; ============================================================================

sub_FFF509E1:
  ; XREF IN: 0xFFF3B98E(Code_Near_Call)
  FFF509E1  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF509E7  DD3473            mov.w   0E6h[r3], r4
  FFF509EA  7604FF7F          cmp     #7FFFh, r4
  FFF509EE  210E              bne.b   loc_FFF509FC  ; XREF OUT: 0xFFF509FC:loc_FFF509FC
  FFF509F0  FB42B0360000      mov.l   #byte_36B0, r4  ; XREF OUT: 0x000036B0:byte_36B0
  FFF509F6  F849FF7F          mov.w   #7FFFh, [r4]
  FFF509FA  2E10              bra.b   loc_FFF50A0A  ; XREF OUT: 0xFFF50A0A:loc_FFF50A0A
loc_FFF509FC:
  ; XREF IN: 0xFFF509EE(Code_Near_Jump)
  FFF509FC  FD748405          div     #5, r4
  FFF50A00  EF45              mov.l   r4, r5
  FFF50A02  FB42B0360000      mov.l   #byte_36B0, r4  ; XREF OUT: 0x000036B0:byte_36B0
  FFF50A08  D345              mov.w   r5, [r4]
loc_FFF50A0A:
  ; XREF IN: 0xFFF509FA(Code_Near_Jump)
  FFF50A0A  FB422BD90000      mov.l   #byte_D92B, r4  ; XREF OUT: 0x0000D92B:byte_D92B
  FFF50A10  C134E8            mov.b   0E8h[r3], [r4]
  FFF50A13  FB422CD90000      mov.l   #byte_D92C, r4  ; XREF OUT: 0x0000D92C:byte_D92C
  FFF50A19  FB52C40C0000      mov.l   #byte_CC4, r5  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50A1F  C134B5            mov.b   0B5h[r3], [r4]
  FFF50A22  5954B4            movu.b  0B4h[r5], r4
  FFF50A25  FB322DD90000      mov.l   #byte_D92D, r3  ; XREF OUT: 0x0000D92D:byte_D92D
  FFF50A2B  FD8645            shlr    #6, r4, r5
  FFF50A2E  C335              mov.b   r5, [r3]
  FFF50A30  FDDC45            shll    #1Ch, r4, r5
  FFF50A33  69E5              shlr    #1Eh, r5
  FFF50A35  FB422ED90000      mov.l   #byte_D92E, r4  ; XREF OUT: 0x0000D92E:byte_D92E
  FFF50A3B  C345              mov.b   r5, [r4]
  FFF50A3D  02                rts
