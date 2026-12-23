; ============================================================================
; Function: sub_FFF38EF3
; Address:  0xFFF38EF3 - 0xFFF38F27 (size=52 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38EF3:
  ; XREF IN: 0xFFF8148C(Data_Offset)
  FFF38EF3  6E67              pushm   r6-r7
  FFF38EF5  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF38EFB  B94D              movu.w  0Ah[r4], r5
  FFF38EFD  EF17              mov.l   r1, r7
  FFF38EFF  6616              mov.l   #1, r6
  FFF38F01  755536            cmp     #36h, r5 ; '6'
  FFF38F04  2112              bne.b   loc_FFF38F16  ; XREF OUT: 0xFFF38F16:loc_FFF38F16
  FFF38F06  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF38F0C  F457              btst    #7, [r5].b
  FFF38F0E  18                bne.s   loc_FFF38F16  ; XREF OUT: 0xFFF38F16:loc_FFF38F16
  FFF38F0F  F87400            mov.b   #0, [r7]
  FFF38F12  6606              mov.l   #0, r6
  FFF38F14  2E0E              bra.b   loc_FFF38F22  ; XREF OUT: 0xFFF38F22:loc_FFF38F22
loc_FFF38F16:
  ; XREF IN: 0xFFF38F04(Code_Near_Jump), 0xFFF38F0E(Code_Near_Jump)
  FFF38F16  FB12D38EF3FF      mov.l   #sub_FFF38ED3, r1  ; XREF OUT: 0xFFF38ED3:sub_FFF38ED3
  FFF38F1C  3940E6            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38F1F  F87401            mov.b   #1, [r7]
loc_FFF38F22:
  ; XREF IN: 0xFFF38F14(Code_Near_Jump)
  FFF38F22  EF61              mov.l   r6, r1
  FFF38F24  3F6702            rtsd    #8, r6-r7
