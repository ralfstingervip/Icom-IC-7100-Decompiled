; ============================================================================
; Function: sub_FFF0B10D
; Address:  0xFFF0B10D - 0xFFF0B136 (size=41 bytes, chunks=1)
; ============================================================================

sub_FFF0B10D:
  ; XREF IN: 0xFFF7DA68(Data_Offset)
  FFF0B10D  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0B113  B63D              movu.b  19h[r3], r5
  FFF0B115  6105              cmp     #0, r5
  FFF0B117  210F              bne.b   loc_FFF0B126  ; XREF OUT: 0xFFF0B126:loc_FFF0B126
  FFF0B119  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0B11F  F454              btst    #4, [r5].b
  FFF0B121  FCDB52            scgeu.l r5
  FFF0B124  2E0D              bra.b   loc_FFF0B131  ; XREF OUT: 0xFFF0B131:loc_FFF0B131
loc_FFF0B126:
  ; XREF IN: 0xFFF0B117(Code_Near_Jump)
  FFF0B126  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0B12C  F453              btst    #3, [r5].b
  FFF0B12E  FCDB52            scgeu.l r5
loc_FFF0B131:
  ; XREF IN: 0xFFF0B124(Code_Near_Jump)
  FFF0B131  C315              mov.b   r5, [r1]
  FFF0B133  6211              add     #1, r1
  FFF0B135  02                rts
