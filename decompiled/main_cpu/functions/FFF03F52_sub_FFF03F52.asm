; ============================================================================
; Function: sub_FFF03F52
; Address:  0xFFF03F52 - 0xFFF03FFD (size=171 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF03915 (sub_FFF03915) [Code_Near_Call]
;   -> 0xFFF038F8 (sub_FFF038F8) [Code_Near_Call]
;   -> 0xFFF356AF (sub_FFF356AF) [Code_Near_Call]
;   -> 0xFFF03932 (sub_FFF03932) [Code_Near_Call]
;   -> 0xFFF356B7 (sub_FFF356B7) [Code_Near_Call]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Jump]
; ============================================================================

sub_FFF03F52:
  ; XREF IN: 0xFFF7CFD0(Data_Offset)
  FFF03F52  6E6B              pushm   r6-r11
  FFF03F54  FBB2102C0000      mov.l   #byte_2C10, r11  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03F5A  5DB102            movu.w  4[r11], r1
  FFF03F5D  6627              mov.l   #2, r7
  FFF03F5F  39B6F9            bsr.w   sub_FFF03915  ; XREF OUT: 0xFFF03915:sub_FFF03915
  FFF03F62  EF19              mov.l   r1, r9
  FFF03F64  5DB102            movu.w  4[r11], r1
  FFF03F67  3991F9            bsr.w   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF03F6A  EF1A              mov.l   r1, r10
  FFF03F6C  05431703          bsr.a   sub_FFF356AF  ; XREF OUT: 0xFFF356AF:sub_FFF356AF
  FFF03F70  5DB402            movu.w  4[r11], r4
  FFF03F73  EF18              mov.l   r1, r8
  FFF03F75  75541C            cmp     #1Ch, r4
  FFF03F78  2017              beq.b   loc_FFF03F8F  ; XREF OUT: 0xFFF03F8F:loc_FFF03F8F
  FFF03F7A  755424            cmp     #24h, r4 ; '$'
  FFF03F7D  2012              beq.b   loc_FFF03F8F  ; XREF OUT: 0xFFF03F8F:loc_FFF03F8F
  FFF03F7F  75542C            cmp     #2Ch, r4 ; ','
  FFF03F82  200D              beq.b   loc_FFF03F8F  ; XREF OUT: 0xFFF03F8F:loc_FFF03F8F
  FFF03F84  75543C            cmp     #3Ch, r4 ; '<'
  FFF03F87  10                beq.s   loc_FFF03F8F  ; XREF OUT: 0xFFF03F8F:loc_FFF03F8F
  FFF03F88  EF86              mov.l   r8, r6
  FFF03F8A  755446            cmp     #46h, r4 ; 'F'
  FFF03F8D  210D              bne.b   loc_FFF03F9A  ; XREF OUT: 0xFFF03F9A:loc_FFF03F9A
loc_FFF03F8F:
  ; XREF IN: 0xFFF03F78(Code_Near_Jump), 0xFFF03F7D(Code_Near_Jump), 0xFFF03F82(Code_Near_Jump), 0xFFF03F87(Code_Near_Jump)
  FFF03F8F  EF85              mov.l   r8, r5
  FFF03F91  751513            mul     #13h, r5
  FFF03F94  FD748514          div     #14h, r5
  FFF03F98  EF56              mov.l   r5, r6
loc_FFF03F9A:
  ; XREF IN: 0xFFF03F8D(Code_Near_Jump)
  FFF03F9A  6014              sub     #1, r4
  FFF03F9C  5F41              movu.w  r4, r1
  FFF03F9E  75511A            cmp     #1Ah, r1
  FFF03FA1  11                beq.s   loc_FFF03FAA  ; XREF OUT: 0xFFF03FAA:loc_FFF03FAA
  FFF03FA2  755122            cmp     #22h, r1 ; '"'
  FFF03FA5  15                beq.s   loc_FFF03FAA  ; XREF OUT: 0xFFF03FAA:loc_FFF03FAA
  FFF03FA6  75512A            cmp     #2Ah, r1 ; '*'
  FFF03FA9  1B                bne.s   loc_FFF03FAC  ; XREF OUT: 0xFFF03FAC:loc_FFF03FAC
loc_FFF03FAA:
  ; XREF IN: 0xFFF03FA1(Code_Near_Jump), 0xFFF03FA5(Code_Near_Jump)
  FFF03FAA  6011              sub     #1, r1
loc_FFF03FAC:
  ; XREF IN: 0xFFF03FA9(Code_Near_Jump)
  FFF03FAC  5F11              movu.w  r1, r1
  FFF03FAE  394AF9            bsr.w   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF03FB1  5F66              movu.w  r6, r6
  FFF03FB3  7194FE            add     #-2, r9, r4
  FFF03FB6  06C446            cmp     [r4].uw, r6
  FFF03FB9  2B3D              ble.b   loc_FFF03FF6  ; XREF OUT: 0xFFF03FF6:loc_FFF03FF6
  FFF03FBB  FB32BCD50000      mov.l   #byte_D5BC, r3  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF03FC1  5834              movu.b  [r3], r4
  FFF03FC3  4414              cmp     [r1], r4
  FFF03FC5  2B31              ble.b   loc_FFF03FF6  ; XREF OUT: 0xFFF03FF6:loc_FFF03FF6
  FFF03FC7  D398              mov.w   r8, [r9]
  FFF03FC9  C03A              mov.b   [r3], [r10]
  FFF03FCB  5DB102            movu.w  4[r11], r1
  FFF03FCE  75511C            cmp     #1Ch, r1
  FFF03FD1  2014              beq.b   loc_FFF03FE5  ; XREF OUT: 0xFFF03FE5:loc_FFF03FE5
  FFF03FD3  755124            cmp     #24h, r1 ; '$'
  FFF03FD6  200F              beq.b   loc_FFF03FE5  ; XREF OUT: 0xFFF03FE5:loc_FFF03FE5
  FFF03FD8  75512C            cmp     #2Ch, r1 ; ','
  FFF03FDB  12                beq.s   loc_FFF03FE5  ; XREF OUT: 0xFFF03FE5:loc_FFF03FE5
  FFF03FDC  75513C            cmp     #3Ch, r1 ; '<'
  FFF03FDF  16                beq.s   loc_FFF03FE5  ; XREF OUT: 0xFFF03FE5:loc_FFF03FE5
  FFF03FE0  755146            cmp     #46h, r1 ; 'F'
  FFF03FE3  2111              bne.b   loc_FFF03FF4  ; XREF OUT: 0xFFF03FF4:loc_FFF03FF4
loc_FFF03FE5:
  ; XREF IN: 0xFFF03FD1(Code_Near_Jump), 0xFFF03FD6(Code_Near_Jump), 0xFFF03FDB(Code_Near_Jump), 0xFFF03FDF(Code_Near_Jump)
  FFF03FE5  394DF9            bsr.w   sub_FFF03932  ; XREF OUT: 0xFFF03932:sub_FFF03932
  FFF03FE8  711600            add     #0, r1, r6
  FFF03FEB  11                beq.s   loc_FFF03FF4  ; XREF OUT: 0xFFF03FF4:loc_FFF03FF4
  FFF03FEC  D368              mov.w   r8, [r6]
  FFF03FEE  05C91603          bsr.a   sub_FFF356B7  ; XREF OUT: 0xFFF356B7:sub_FFF356B7
  FFF03FF2  9069              mov.w   r1, 2[r6]
loc_FFF03FF4:
  ; XREF IN: 0xFFF03FE3(Code_Near_Jump), 0xFFF03FEB(Code_Near_Jump)
  FFF03FF4  6617              mov.l   #1, r7
loc_FFF03FF6:
  ; XREF IN: 0xFFF03FB9(Code_Near_Jump), 0xFFF03FC5(Code_Near_Jump)
  FFF03FF6  EF71              mov.l   r7, r1
  FFF03FF8  6F6B              popm    r6-r11
  FFF03FFA  380208            bra.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
