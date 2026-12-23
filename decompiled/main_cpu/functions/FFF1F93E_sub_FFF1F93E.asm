; ============================================================================
; Function: sub_FFF1F93E
; Address:  0xFFF1F93E - 0xFFF1F998 (size=90 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF2C0D2 (sub_FFF2C0D2) [Code_Near_Call]
;   -> 0xFFF1D881 (sub_FFF1D881) [Code_Near_Call]
;   -> 0xFFF2C0EB (sub_FFF2C0EB) [Code_Near_Call]
;   -> 0xFFF1F914 (sub_FFF1F914) [Code_Near_Call]
; ============================================================================

sub_FFF1F93E:
  ; XREF IN: 0xFFF7F714(Data_Offset)
  FFF1F93E  7EA6              push.l  r6
  FFF1F940  6040              sub     #4, sp
  FFF1F942  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1F948  5851              movu.b  [r5], r1
  FFF1F94A  EF16              mov.l   r1, r6
  FFF1F94C  0586C700          bsr.a   sub_FFF2C0D2  ; XREF OUT: 0xFFF2C0D2:sub_FFF2C0D2
  FFF1F950  6101              cmp     #0, r1
  FFF1F952  19                bne.s   loc_FFF1F95B  ; XREF OUT: 0xFFF1F95B:loc_FFF1F95B
  FFF1F953  392EDF            bsr.w   sub_FFF1D881  ; XREF OUT: 0xFFF1D881:sub_FFF1D881
  FFF1F956  F80400            mov.b   #0, 4+var_4[sp]
  FFF1F959  2E3A              bra.b   loc_FFF1F993  ; XREF OUT: 0xFFF1F993:loc_FFF1F993
loc_FFF1F95B:
  ; XREF IN: 0xFFF1F952(Code_Near_Jump)
  FFF1F95B  EF02              mov.l   sp, r2
  FFF1F95D  EF61              mov.l   r6, r1
  FFF1F95F  058CC700          bsr.a   sub_FFF2C0EB  ; XREF OUT: 0xFFF2C0EB:sub_FFF2C0EB
  FFF1F963  6101              cmp     #0, r1
  FFF1F965  10                beq.s   loc_FFF1F96D  ; XREF OUT: 0xFFF1F96D:loc_FFF1F96D
  FFF1F966  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1F96C  0F                bra.s   loc_FFF1F973  ; XREF OUT: 0xFFF1F973:loc_FFF1F973
loc_FFF1F96D:
  ; XREF IN: 0xFFF1F965(Code_Near_Jump)
  FFF1F96D  FB1298F9F1FF      mov.l   #sub_FFF1F998, r1  ; XREF OUT: 0xFFF1F998:sub_FFF1F998
loc_FFF1F973:
  ; XREF IN: 0xFFF1F96C(Code_Near_Jump)
  FFF1F973  FB4222340000      mov.l   #byte_3422, r4  ; XREF OUT: 0x00003422:byte_3422
  FFF1F979  5C45              movu.w  [r4], r5
  FFF1F97B  FB22A7F9F1FF      mov.l   #sub_FFF1F9A7, r2  ; XREF OUT: 0xFFF1F9A7:sub_FFF1F9A7
  FFF1F981  4B65              add     r6, r5
  FFF1F983  5F53              movu.w  r5, r3
  FFF1F985  398FFF            bsr.w   sub_FFF1F914  ; XREF OUT: 0xFFF1F914:sub_FFF1F914
  FFF1F988  6101              cmp     #0, r1
  FFF1F98A  11                beq.s   loc_FFF1F993  ; XREF OUT: 0xFFF1F993:loc_FFF1F993
  FFF1F98B  5805              movu.b  4+var_4[sp], r5
  FFF1F98D  6125              cmp     #2, r5
  FFF1F98F  1C                bne.s   loc_FFF1F993  ; XREF OUT: 0xFFF1F993:loc_FFF1F993
  FFF1F990  F80401            mov.b   #1, 4+var_4[sp]
loc_FFF1F993:
  ; XREF IN: 0xFFF1F959(Code_Near_Jump), 0xFFF1F98A(Code_Near_Jump), 0xFFF1F98F(Code_Near_Jump)
  FFF1F993  5801              movu.b  4+var_4[sp], r1
  FFF1F995  3F6602            rtsd    #8, r6-r6
