; ============================================================================
; Function: sub_FFF38450
; Address:  0xFFF38450 - 0xFFF3847E (size=46 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38450:
  ; XREF IN: 0xFFF805EC(Data_Offset)
  FFF38450  7EA6              push.l  r6
  FFF38452  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF38458  EF16              mov.l   r1, r6
  FFF3845A  F55732            btst    #7, 32h[r5].b
  FFF3845D  2110              bne.b   loc_FFF3846D  ; XREF OUT: 0xFFF3846D:loc_FFF3846D
  FFF3845F  FB124984F3FF      mov.l   #sub_FFF38449, r1  ; XREF OUT: 0xFFF38449:sub_FFF38449
  FFF38465  39F7F0            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38468  F86401            mov.b   #1, [r6]
  FFF3846B  2E0E              bra.b   loc_FFF38479  ; XREF OUT: 0xFFF38479:loc_FFF38479
loc_FFF3846D:
  ; XREF IN: 0xFFF3845D(Code_Near_Jump)
  FFF3846D  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF38473  39E9F0            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38476  F86402            mov.b   #2, [r6]
loc_FFF38479:
  ; XREF IN: 0xFFF3846B(Code_Near_Jump)
  FFF38479  6611              mov.l   #1, r1
  FFF3847B  3F6601            rtsd    #4, r6-r6
