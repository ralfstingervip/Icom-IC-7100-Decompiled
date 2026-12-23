; ============================================================================
; Function: sub_FFF1FA91
; Address:  0xFFF1FA91 - 0xFFF1FB1D (size=140 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF2C0D2 (sub_FFF2C0D2) [Code_Near_Call]
;   -> 0xFFF2C9FF (sub_FFF2C9FF) [Code_Near_Call]
;   -> 0xFFF2C26A (sub_FFF2C26A) [Code_Near_Call]
;   -> 0xFFF1F914 (sub_FFF1F914) [Code_Near_Call]
;   -> 0xFFF1D881 (sub_FFF1D881) [Code_Near_Call]
; ============================================================================

sub_FFF1FA91:
  ; XREF IN: 0xFFF7F74C(Data_Offset)
  FFF1FA91  6E67              pushm   r6-r7
  FFF1FA93  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1FA99  5851              movu.b  [r5], r1
  FFF1FA9B  EF16              mov.l   r1, r6
  FFF1FA9D  0535C600          bsr.a   sub_FFF2C0D2  ; XREF OUT: 0xFFF2C0D2:sub_FFF2C0D2
  FFF1FAA1  6101              cmp     #0, r1
  FFF1FAA3  2072              beq.b   loc_FFF1FB15  ; XREF OUT: 0xFFF1FB15:loc_FFF1FB15
  FFF1FAA5  FB321E340000      mov.l   #byte_341E, r3  ; XREF OUT: 0x0000341E:byte_341E
  FFF1FAAB  5C35              movu.w  [r3], r5
  FFF1FAAD  FB722CFBF1FF      mov.l   #sub_FFF1FB2C, r7  ; XREF OUT: 0xFFF1FB2C:sub_FFF1FB2C
  FFF1FAB3  7555A8            cmp     #-58h, r5
  FFF1FAB6  200F              beq.b   loc_FFF1FAC5  ; XREF OUT: 0xFFF1FAC5:loc_FFF1FAC5
  FFF1FAB8  7555A9            cmp     #-57h, r5
  FFF1FABB  12                beq.s   loc_FFF1FAC5  ; XREF OUT: 0xFFF1FAC5:loc_FFF1FAC5
  FFF1FABC  7555AA            cmp     #-56h, r5
  FFF1FABF  16                beq.s   loc_FFF1FAC5  ; XREF OUT: 0xFFF1FAC5:loc_FFF1FAC5
  FFF1FAC0  7555AB            cmp     #-55h, r5
  FFF1FAC3  2112              bne.b   loc_FFF1FAD5  ; XREF OUT: 0xFFF1FAD5:loc_FFF1FAD5
loc_FFF1FAC5:
  ; XREF IN: 0xFFF1FAB6(Code_Near_Jump), 0xFFF1FABB(Code_Near_Jump), 0xFFF1FABF(Code_Near_Jump)
  FFF1FAC5  FB4222340000      mov.l   #byte_3422, r4  ; XREF OUT: 0x00003422:byte_3422
  FFF1FACB  5C45              movu.w  [r4], r5
  FFF1FACD  4B65              add     r6, r5
  FFF1FACF  5B51              movu.b  r5, r1
  FFF1FAD1  052ECF00          bsr.a   sub_FFF2C9FF  ; XREF OUT: 0xFFF2C9FF:sub_FFF2C9FF
loc_FFF1FAD5:
  ; XREF IN: 0xFFF1FAC3(Code_Near_Jump)
  FFF1FAD5  FB321E340000      mov.l   #byte_341E, r3  ; XREF OUT: 0x0000341E:byte_341E
  FFF1FADB  5C35              movu.w  [r3], r5
  FFF1FADD  5B51              movu.b  r5, r1
  FFF1FADF  058BC700          bsr.a   sub_FFF2C26A  ; XREF OUT: 0xFFF2C26A:sub_FFF2C26A
  FFF1FAE3  6101              cmp     #0, r1
  FFF1FAE5  201B              beq.b   loc_FFF1FB00  ; XREF OUT: 0xFFF1FB00:loc_FFF1FB00
  FFF1FAE7  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1FAED  FB3EFFFF00        mov.l   #byte_FFFF, r3  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF1FAF2  EF72              mov.l   r7, r2
  FFF1FAF4  3920FE            bsr.w   sub_FFF1F914  ; XREF OUT: 0xFFF1F914:sub_FFF1F914
  FFF1FAF7  6101              cmp     #0, r1
  FFF1FAF9  2117              bne.b   loc_FFF1FB10  ; XREF OUT: 0xFFF1FB10:loc_FFF1FB10
  FFF1FAFB  6621              mov.l   #2, r1
  FFF1FAFD  3F6702            rtsd    #8, r6-r7
loc_FFF1FB00:
  ; XREF IN: 0xFFF1FAE5(Code_Near_Jump)
  FFF1FB00  FB121DFBF1FF      mov.l   #sub_FFF1FB1D, r1  ; XREF OUT: 0xFFF1FB1D:sub_FFF1FB1D
  FFF1FB06  FB3EFFFF00        mov.l   #byte_FFFF, r3  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF1FB0B  EF72              mov.l   r7, r2
  FFF1FB0D  3907FE            bsr.w   sub_FFF1F914  ; XREF OUT: 0xFFF1F914:sub_FFF1F914
loc_FFF1FB10:
  ; XREF IN: 0xFFF1FAF9(Code_Near_Jump)
  FFF1FB10  6611              mov.l   #1, r1
  FFF1FB12  3F6702            rtsd    #8, r6-r7
loc_FFF1FB15:
  ; XREF IN: 0xFFF1FAA3(Code_Near_Jump)
  FFF1FB15  396CDD            bsr.w   sub_FFF1D881  ; XREF OUT: 0xFFF1D881:sub_FFF1D881
  FFF1FB18  6601              mov.l   #0, r1
  FFF1FB1A  3F6702            rtsd    #8, r6-r7
