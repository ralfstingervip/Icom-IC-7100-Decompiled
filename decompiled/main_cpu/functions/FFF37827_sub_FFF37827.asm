; ============================================================================
; Function: sub_FFF37827
; Address:  0xFFF37827 - 0xFFF378AF (size=136 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF4CB27 (sub_FFF4CB27) [Code_Near_Call]
;   -> 0xFFF36FBC (sub_FFF36FBC) [Code_Near_Call]
; ============================================================================

sub_FFF37827:
  ; XREF IN: 0xFFF7FE38(Data_Offset), 0xFFF7FE68(Data_Offset)
  FFF37827  7EA6              push.l  r6
  FFF37829  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF3782F  5845              movu.b  [r4], r5
  FFF37831  FB3204FEF7FF      mov.l   #unk_FFF7FE04, r3  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF37837  751530            mul     #30h, r5 ; '0'
  FFF3783A  4B53              add     r5, r3
  FFF3783C  AA35              mov.l   20h[r3], r5
  FFF3783E  AABC              mov.l   2Ch[r3], r4
  FFF37840  5856              movu.b  [r5], r6
  FFF37842  4B64              add     r6, r4
  FFF37844  5845              movu.b  [r4], r5
  FFF37846  755514            cmp     #14h, r5
  FFF37849  16                beq.s   loc_FFF3784F  ; XREF OUT: 0xFFF3784F:loc_FFF3784F
  FFF3784A  755515            cmp     #15h, r5
  FFF3784D  2112              bne.b   loc_FFF3785F  ; XREF OUT: 0xFFF3785F:loc_FFF3785F
loc_FFF3784F:
  ; XREF IN: 0xFFF37849(Code_Near_Jump)
  FFF3784F  05D245FF          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF37853  754215            mov.l   #15h, r2
  FFF37856  6111              cmp     #1, r1
  FFF37858  2145              bne.b   loc_FFF3789D  ; XREF OUT: 0xFFF3789D:loc_FFF3789D
  FFF3785A  754214            mov.l   #14h, r2
  FFF3785D  2E40              bra.b   loc_FFF3789D  ; XREF OUT: 0xFFF3789D:loc_FFF3789D
loc_FFF3785F:
  ; XREF IN: 0xFFF3784D(Code_Near_Jump)
  FFF3785F  755516            cmp     #16h, r5
  FFF37862  210F              bne.b   loc_FFF37871  ; XREF OUT: 0xFFF37871:loc_FFF37871
  FFF37864  05C35201          bsr.a   sub_FFF4CB27  ; XREF OUT: 0xFFF4CB27:sub_FFF4CB27
  FFF37868  6101              cmp     #0, r1
  FFF3786A  2040              beq.b   loc_FFF378AA  ; XREF OUT: 0xFFF378AA:loc_FFF378AA
  FFF3786C  754217            mov.l   #17h, r2
  FFF3786F  2E2E              bra.b   loc_FFF3789D  ; XREF OUT: 0xFFF3789D:loc_FFF3789D
loc_FFF37871:
  ; XREF IN: 0xFFF37862(Code_Near_Jump)
  FFF37871  755517            cmp     #17h, r5
  FFF37874  210F              bne.b   loc_FFF37883  ; XREF OUT: 0xFFF37883:loc_FFF37883
  FFF37876  05B15201          bsr.a   sub_FFF4CB27  ; XREF OUT: 0xFFF4CB27:sub_FFF4CB27
  FFF3787A  6111              cmp     #1, r1
  FFF3787C  202E              beq.b   loc_FFF378AA  ; XREF OUT: 0xFFF378AA:loc_FFF378AA
  FFF3787E  754216            mov.l   #16h, r2
  FFF37881  2E1C              bra.b   loc_FFF3789D  ; XREF OUT: 0xFFF3789D:loc_FFF3789D
loc_FFF37883:
  ; XREF IN: 0xFFF37874(Code_Near_Jump)
  FFF37883  755512            cmp     #12h, r5
  FFF37886  16                beq.s   loc_FFF3788C  ; XREF OUT: 0xFFF3788C:loc_FFF3788C
  FFF37887  75551D            cmp     #1Dh, r5
  FFF3788A  2120              bne.b   loc_FFF378AA  ; XREF OUT: 0xFFF378AA:loc_FFF378AA
loc_FFF3788C:
  ; XREF IN: 0xFFF37886(Code_Near_Jump)
  FFF3788C  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF37892  B94D              movu.w  0Ah[r4], r5
  FFF37894  75421D            mov.l   #1Dh, r2
  FFF37897  6185              cmp     #8, r5
  FFF37899  14                beq.s   loc_FFF3789D  ; XREF OUT: 0xFFF3789D:loc_FFF3789D
  FFF3789A  754212            mov.l   #12h, r2
loc_FFF3789D:
  ; XREF IN: 0xFFF37858(Code_Near_Jump), 0xFFF3785D(Code_Near_Jump), 0xFFF3786F(Code_Near_Jump), 0xFFF37881(Code_Near_Jump), 0xFFF37899(Code_Near_Jump)
  FFF3789D  FB52AC070000      mov.l   #byte_7AC, r5  ; XREF OUT: 0x000007AC:byte_7AC
  FFF378A3  5851              movu.b  [r5], r1
  FFF378A5  3917F7            bsr.w   sub_FFF36FBC  ; XREF OUT: 0xFFF36FBC:sub_FFF36FBC
  FFF378A8  EF16              mov.l   r1, r6
loc_FFF378AA:
  ; XREF IN: 0xFFF3786A(Code_Near_Jump), 0xFFF3787C(Code_Near_Jump), 0xFFF3788A(Code_Near_Jump)
  FFF378AA  EF61              mov.l   r6, r1
  FFF378AC  3F6601            rtsd    #4, r6-r6
