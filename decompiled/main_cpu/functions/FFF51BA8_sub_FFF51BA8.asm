; ============================================================================
; Function: sub_FFF51BA8
; Address:  0xFFF51BA8 - 0xFFF51C15 (size=109 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF509D8 (sub_FFF509CB) [Code_Near_Call]
;   <- 0xFFF50EC0 (sub_FFF50E1C) [Code_Near_Call]
;   <- 0xFFF51D44 (sub_FFF51CB3) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4D11F (sub_FFF4D11F) [Code_Near_Call]
;   -> 0xFFF4D283 (sub_FFF4D283) [Code_Near_Call]
; ============================================================================

sub_FFF51BA8:
  ; XREF IN: 0xFFF509D8(Code_Near_Call), 0xFFF50EC0(Code_Near_Call), 0xFFF51D44(Code_Near_Call)
  FFF51BA8  6E6B              pushm   r6-r11
  FFF51BAA  EF19              mov.l   r1, r9
  FFF51BAC  6607              mov.l   #0, r7
  FFF51BAE  5F2A              movu.w  r2, r10
  FFF51BB0  FBB2C40C0000      mov.l   #byte_CC4, r11  ; XREF OUT: 0x00000CC4:byte_CC4
loc_FFF51BB6:
  ; XREF IN: 0xFFF51C10(Code_Near_Jump)
  FFF51BB6  6606              mov.l   #0, r6
  FFF51BB8  6608              mov.l   #0, r8
loc_FFF51BBA:
  ; XREF IN: 0xFFF51C0A(Code_Near_Jump)
  FFF51BBA  5F77              movu.w  r7, r7
  FFF51BBC  06C5B703          cmp     6[r11].uw, r7
  FFF51BC0  290C              blt.b   loc_FFF51BCC  ; XREF OUT: 0xFFF51BCC:loc_FFF51BCC
  FFF51BC2  FB5EFFFF00        mov.l   #byte_FFFF, r5  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF51BC7  FE1695            mov.w   r5, [r6, r9]
  FFF51BCA  2E36              bra.b   loc_FFF51C00  ; XREF OUT: 0xFFF51C00:loc_FFF51C00
loc_FFF51BCC:
  ; XREF IN: 0xFFF51BC0(Code_Near_Jump)
  FFF51BCC  59B5EC            movu.b  0ECh[r11], r5
  FFF51BCF  6115              cmp     #1, r5
  FFF51BD1  2111              bne.b   loc_FFF51BE2  ; XREF OUT: 0xFFF51BE2:loc_FFF51BE2
  FFF51BD3  5DB502            movu.w  4[r11], r5
  FFF51BD6  6602              mov.l   #0, r2
  FFF51BD8  4B75              add     r7, r5
  FFF51BDA  5F51              movu.w  r5, r1
  FFF51BDC  0543B5FF          bsr.a   sub_FFF4D11F  ; XREF OUT: 0xFFF4D11F:sub_FFF4D11F
  FFF51BE0  2E14              bra.b   loc_FFF51BF4  ; XREF OUT: 0xFFF51BF4:loc_FFF51BF4
loc_FFF51BE2:
  ; XREF IN: 0xFFF51BD1(Code_Near_Jump)
  FFF51BE2  6125              cmp     #2, r5
  FFF51BE4  15                beq.s   loc_FFF51BE9  ; XREF OUT: 0xFFF51BE9:loc_FFF51BE9
  FFF51BE5  6135              cmp     #3, r5
  FFF51BE7  2111              bne.b   loc_FFF51BF8  ; XREF OUT: 0xFFF51BF8:loc_FFF51BF8
loc_FFF51BE9:
  ; XREF IN: 0xFFF51BE4(Code_Near_Jump)
  FFF51BE9  5DB502            movu.w  4[r11], r5
  FFF51BEC  4B75              add     r7, r5
  FFF51BEE  5F51              movu.w  r5, r1
  FFF51BF0  0593B6FF          bsr.a   sub_FFF4D283  ; XREF OUT: 0xFFF4D283:sub_FFF4D283
loc_FFF51BF4:
  ; XREF IN: 0xFFF51BE0(Code_Near_Jump)
  FFF51BF4  6101              cmp     #0, r1
  FFF51BF6  2010              beq.b   loc_FFF51C06  ; XREF OUT: 0xFFF51C06:loc_FFF51C06
loc_FFF51BF8:
  ; XREF IN: 0xFFF51BE7(Code_Near_Jump)
  FFF51BF8  5DB402            movu.w  4[r11], r4
  FFF51BFB  4B74              add     r7, r4
  FFF51BFD  FE1694            mov.w   r4, [r6, r9]
loc_FFF51C00:
  ; XREF IN: 0xFFF51BCA(Code_Near_Jump)
  FFF51C00  6216              add     #1, r6
  FFF51C02  5F66              movu.w  r6, r6
  FFF51C04  EF68              mov.l   r6, r8
loc_FFF51C06:
  ; XREF IN: 0xFFF51BF6(Code_Near_Jump)
  FFF51C06  6217              add     #1, r7
  FFF51C08  6148              cmp     #4, r8
  FFF51C0A  29B0              blt.b   loc_FFF51BBA  ; XREF OUT: 0xFFF51BBA:loc_FFF51BBA
  FFF51C0C  5F77              movu.w  r7, r7
  FFF51C0E  47A7              cmp     r10, r7
  FFF51C10  2BA6              ble.b   loc_FFF51BB6  ; XREF OUT: 0xFFF51BB6:loc_FFF51BB6
  FFF51C12  3F6B06            rtsd    #18h, r6-r11
