; ============================================================================
; Function: sub_FFF38620
; Address:  0xFFF38620 - 0xFFF3864E (size=46 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38620:
  ; XREF IN: 0xFFF8079C(Data_Offset)
  FFF38620  7EA6              push.l  r6
  FFF38622  F81402            mov.b   #2, [r1]
  FFF38625  FB42D5E60000      mov.l   #byte_E6D5, r4  ; XREF OUT: 0x0000E6D5:byte_E6D5
  FFF3862B  5845              movu.b  [r4], r5
  FFF3862D  EF16              mov.l   r1, r6
  FFF3862F  6105              cmp     #0, r5
  FFF38631  200F              beq.b   loc_FFF38640  ; XREF OUT: 0xFFF38640:loc_FFF38640
  FFF38633  FB120D86F3FF      mov.l   #sub_FFF3860D, r1  ; XREF OUT: 0xFFF3860D:sub_FFF3860D
  FFF38639  3923EF            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF3863C  F86401            mov.b   #1, [r6]
  FFF3863F  0A                bra.s   loc_FFF38649  ; XREF OUT: 0xFFF38649:loc_FFF38649
loc_FFF38640:
  ; XREF IN: 0xFFF38631(Code_Near_Jump)
  FFF38640  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF38646  3916EF            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
loc_FFF38649:
  ; XREF IN: 0xFFF3863F(Code_Near_Jump)
  FFF38649  6611              mov.l   #1, r1
  FFF3864B  3F6601            rtsd    #4, r6-r6
