; ============================================================================
; Function: sub_FFF38F57
; Address:  0xFFF38F57 - 0xFFF38F8E (size=55 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF69C7D (sub_FFF69C7D) [Code_Near_Call]
;   -> 0xFFF6B639 (sub_FFF6B639) [Code_Near_Call]
;   -> 0xFFF6B70A (sub_FFF6B70A) [Code_Near_Call]
; ============================================================================

sub_FFF38F57:
  ; XREF IN: 0xFFF38FEC(Data_Offset)
  FFF38F57  6E67              pushm   r6-r7
  FFF38F59  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF38F5F  B94D              movu.w  0Ah[r4], r5
  FFF38F61  EF17              mov.l   r1, r7
  FFF38F63  6606              mov.l   #0, r6
  FFF38F65  755536            cmp     #36h, r5 ; '6'
  FFF38F68  210C              bne.b   loc_FFF38F74  ; XREF OUT: 0xFFF38F74:loc_FFF38F74
  FFF38F6A  05130D03          bsr.a   sub_FFF69C7D  ; XREF OUT: 0xFFF69C7D:sub_FFF69C7D
  FFF38F6E  6101              cmp     #0, r1
  FFF38F70  2014              beq.b   loc_FFF38F84  ; XREF OUT: 0xFFF38F84:loc_FFF38F84
  FFF38F72  2E14              bra.b   loc_FFF38F86  ; XREF OUT: 0xFFF38F86:loc_FFF38F86
loc_FFF38F74:
  ; XREF IN: 0xFFF38F68(Code_Near_Jump)
  FFF38F74  FB5220340000      mov.l   #byte_3420, r5  ; XREF OUT: 0x00003420:byte_3420
  FFF38F7A  5C51              movu.w  [r5], r1
  FFF38F7C  05BD2603          bsr.a   sub_FFF6B639  ; XREF OUT: 0xFFF6B639:sub_FFF6B639
  FFF38F80  058A2703          bsr.a   sub_FFF6B70A  ; XREF OUT: 0xFFF6B70A:sub_FFF6B70A
loc_FFF38F84:
  ; XREF IN: 0xFFF38F70(Code_Near_Jump)
  FFF38F84  6626              mov.l   #2, r6
loc_FFF38F86:
  ; XREF IN: 0xFFF38F72(Code_Near_Jump)
  FFF38F86  F87403            mov.b   #3, [r7]
  FFF38F89  EF61              mov.l   r6, r1
  FFF38F8B  3F6702            rtsd    #8, r6-r7
