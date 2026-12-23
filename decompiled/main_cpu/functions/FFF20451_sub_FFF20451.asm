; ============================================================================
; Function: sub_FFF20451
; Address:  0xFFF20451 - 0xFFF20483 (size=50 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1F914 (sub_FFF1F914) [Code_Near_Call]
; ============================================================================

sub_FFF20451:
  ; XREF IN: 0xFFF7F89C(Data_Offset)
  FFF20451  7EA6              push.l  r6
  FFF20453  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF20459  B94D              movu.w  0Ah[r4], r5
  FFF2045B  6616              mov.l   #1, r6
  FFF2045D  755578            cmp     #78h, r5 ; 'x'
  FFF20460  1D                bne.s   loc_FFF20465  ; XREF OUT: 0xFFF20465:loc_FFF20465
  FFF20461  6606              mov.l   #0, r6
  FFF20463  2E1B              bra.b   loc_FFF2047E  ; XREF OUT: 0xFFF2047E:loc_FFF2047E
loc_FFF20465:
  ; XREF IN: 0xFFF20460(Code_Near_Jump)
  FFF20465  FB228304F2FF      mov.l   #sub_FFF20483, r2  ; XREF OUT: 0xFFF20483:sub_FFF20483
  FFF2046B  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF20471  FB3EFFFF00        mov.l   #byte_FFFF, r3  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF20476  399EF4            bsr.w   sub_FFF1F914  ; XREF OUT: 0xFFF1F914:sub_FFF1F914
  FFF20479  6101              cmp     #0, r1
  FFF2047B  1B                bne.s   loc_FFF2047E  ; XREF OUT: 0xFFF2047E:loc_FFF2047E
  FFF2047C  6626              mov.l   #2, r6
loc_FFF2047E:
  ; XREF IN: 0xFFF20463(Code_Near_Jump), 0xFFF2047B(Code_Near_Jump)
  FFF2047E  EF61              mov.l   r6, r1
  FFF20480  3F6601            rtsd    #4, r6-r6
