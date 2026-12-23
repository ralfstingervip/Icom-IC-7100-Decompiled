; ============================================================================
; Function: sub_FFF5E825
; Address:  0xFFF5E825 - 0xFFF5E8B9 (size=148 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F750 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF5D22B (sub_FFF5D22B) [Code_Near_Call]
;   -> 0xFFF5DB7D (sub_FFF5DB7D) [Code_Near_Call]
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
; ============================================================================

sub_FFF5E825:
  ; XREF IN: 0xFFF5F750(Code_Near_Call)
  FFF5E825  6E6C              pushm   r6-r12
  FFF5E827  FB4238690000      mov.l   #byte_6938, r4  ; XREF OUT: 0x00006938:byte_6938
  FFF5E82D  5C45              movu.w  [r4], r5
  FFF5E82F  6105              cmp     #0, r5
  FFF5E831  1A                bne.s   loc_FFF5E83B  ; XREF OUT: 0xFFF5E83B:loc_FFF5E83B
  FFF5E832  FB4286160100      mov.l   #byte_11686, r4  ; XREF OUT: 0x00011686:byte_11686
  FFF5E838  5845              movu.b  [r4], r5
  FFF5E83A  09                bra.s   loc_FFF5E843  ; XREF OUT: 0xFFF5E843:loc_FFF5E843
loc_FFF5E83B:
  ; XREF IN: 0xFFF5E831(Code_Near_Jump)
  FFF5E83B  FB4287160100      mov.l   #byte_11687, r4  ; XREF OUT: 0x00011687:byte_11687
  FFF5E841  5845              movu.b  [r4], r5
loc_FFF5E843:
  ; XREF IN: 0xFFF5E83A(Code_Near_Jump)
  FFF5E843  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5E849  EF52              mov.l   r5, r2
  FFF5E84B  39E0E9            bsr.w   sub_FFF5D22B  ; XREF OUT: 0xFFF5D22B:sub_FFF5D22B
  FFF5E84E  711B00            add     #0, r1, r11
  FFF5E851  2156              bne.b   loc_FFF5E8A7  ; XREF OUT: 0xFFF5E8A7:loc_FFF5E8A7
  FFF5E853  6647              mov.l   #4, r7
  FFF5E855  6606              mov.l   #0, r6
  FFF5E857  FBC260130000      mov.l   #byte_1360, r12  ; XREF OUT: 0x00001360:byte_1360
loc_FFF5E85D:
  ; XREF IN: 0xFFF5E86A(Code_Near_Jump)
  FFF5E85D  FF21C6            add     r12, r6, r1
  FFF5E860  66F2              mov.l   #0Fh, r2
  FFF5E862  391BF3            bsr.w   sub_FFF5DB7D  ; XREF OUT: 0xFFF5DB7D:sub_FFF5DB7D
  FFF5E865  716630            add     #30h, r6, r6 ; '0'
  FFF5E868  6017              sub     #1, r7
  FFF5E86A  21F3              bne.b   loc_FFF5E85D  ; XREF OUT: 0xFFF5E85D:loc_FFF5E85D
  FFF5E86C  6607              mov.l   #0, r7
  FFF5E86E  EF78              mov.l   r7, r8
  FFF5E870  058774FD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF5E874  6649              mov.l   #4, r9
  FFF5E876  FB62C6150100      mov.l   #byte_115C6, r6  ; XREF OUT: 0x000115C6:byte_115C6
  FFF5E87C  71CA14            add     #14h, r12, r10
loc_FFF5E87F:
  ; XREF IN: 0xFFF5E89F(Code_Near_Jump)
  FFF5E87F  FB12B2150100      mov.l   #byte_115B2, r1  ; XREF OUT: 0x000115B2:byte_115B2
  FFF5E885  4B81              add     r8, r1
  FFF5E887  FF22C7            add     r12, r7, r2
  FFF5E88A  754314            mov.l   #14h, r3
  FFF5E88D  7F8F              smovf
  FFF5E88F  718815            add     #15h, r8, r8
  FFF5E892  FEC7A5            movu.b  [r7, r10], r5
  FFF5E895  717730            add     #30h, r7, r7 ; '0'
  FFF5E898  C365              mov.b   r5, [r6]
  FFF5E89A  716615            add     #15h, r6, r6
  FFF5E89D  6019              sub     #1, r9
  FFF5E89F  21E0              bne.b   loc_FFF5E87F  ; XREF OUT: 0xFFF5E87F:loc_FFF5E87F
  FFF5E8A1  057374FD          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF5E8A5  2E0F              bra.b   loc_FFF5E8B4  ; XREF OUT: 0xFFF5E8B4:loc_FFF5E8B4
loc_FFF5E8A7:
  ; XREF IN: 0xFFF5E851(Code_Near_Jump)
  FFF5E8A7  FB12B2150100      mov.l   #byte_115B2, r1  ; XREF OUT: 0x000115B2:byte_115B2
  FFF5E8AD  754354            mov.l   #54h, r3 ; 'T'
  FFF5E8B0  6602              mov.l   #0, r2
  FFF5E8B2  7F88              sstr.b
loc_FFF5E8B4:
  ; XREF IN: 0xFFF5E8A5(Code_Near_Jump)
  FFF5E8B4  EFB1              mov.l   r11, r1
  FFF5E8B6  3F6C07            rtsd    #1Ch, r6-r12
