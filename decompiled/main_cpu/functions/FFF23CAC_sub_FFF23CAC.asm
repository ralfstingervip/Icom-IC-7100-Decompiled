; ============================================================================
; Function: sub_FFF23CAC
; Address:  0xFFF23CAC - 0xFFF23CCC (size=32 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF23CCC (sub_FFF23CCC) [Code_Near_Call]
;   -> 0xFFF1F914 (sub_FFF1F914) [Code_Near_Call]
; ============================================================================

sub_FFF23CAC:
  ; XREF IN: 0xFFF7F95C(Data_Offset)
  FFF23CAC  7EA6              push.l  r6
  FFF23CAE  391E00            bsr.w   sub_FFF23CCC  ; XREF OUT: 0xFFF23CCC:sub_FFF23CCC
  FFF23CB1  EF16              mov.l   r1, r6
  FFF23CB3  FB22433DF2FF      mov.l   #sub_FFF23D43, r2  ; XREF OUT: 0xFFF23D43:sub_FFF23D43
  FFF23CB9  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF23CBF  FB3EFFFF00        mov.l   #byte_FFFF, r3  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF23CC4  3950BC            bsr.w   sub_FFF1F914  ; XREF OUT: 0xFFF1F914:sub_FFF1F914
  FFF23CC7  EF61              mov.l   r6, r1
  FFF23CC9  3F6601            rtsd    #4, r6-r6
