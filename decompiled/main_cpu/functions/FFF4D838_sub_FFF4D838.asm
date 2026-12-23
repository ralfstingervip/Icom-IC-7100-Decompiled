; ============================================================================
; Function: sub_FFF4D838
; Address:  0xFFF4D838 - 0xFFF4D8B5 (size=125 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4CB92 (sub_FFF4CB7D) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF571E9 (sub_FFF571E9) [Code_Near_Call]
;   -> 0xFFF57201 (sub_FFF57201) [Code_Near_Call]
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF1ADA0 (sub_FFF1ADA0) [Code_Near_Call]
;   -> 0xFFF57094 (sub_FFF57094) [Code_Near_Call]
;   -> 0xFFF5720E (sub_FFF5720E) [Code_Near_Call]
;   -> 0xFFF5721B (sub_FFF5721B) [Code_Near_Call]
; ============================================================================

sub_FFF4D838:
  ; XREF IN: 0xFFF4CB92(Code_Near_Call)
  FFF4D838  6E69              pushm   r6-r9
  FFF4D83A  60C0              sub     #0Ch, sp
  FFF4D83C  5B17              movu.b  r1, r7
  FFF4D83E  EF26              mov.l   r2, r6
  FFF4D840  05A99900          bsr.a   sub_FFF571E9  ; XREF OUT: 0xFFF571E9:sub_FFF571E9
  FFF4D844  C301              mov.b   r1, 0Ch+var_C[sp]
  FFF4D846  6609              mov.l   #0, r9
  FFF4D848  05B99900          bsr.a   sub_FFF57201  ; XREF OUT: 0xFFF57201:sub_FFF57201
  FFF4D84C  EF98              mov.l   r9, r8
  FFF4D84E  9101              mov.w   r1, 0Ch+var_4[sp]
  FFF4D850  9081              mov.w   r1, 0Ch+var_8[sp]
  FFF4D852  7701FFFF00        cmp     #0FFFFh, r1
  FFF4D857  210C              bne.b   loc_FFF4D863  ; XREF OUT: 0xFFF4D863:loc_FFF4D863
  FFF4D859  6605              mov.l   #0, r5
  FFF4D85B  9105              mov.w   r5, 0Ch+var_4[sp]
  FFF4D85D  9085              mov.w   r5, 0Ch+var_8[sp]
  FFF4D85F  6618              mov.l   #1, r8
  FFF4D861  2E20              bra.b   loc_FFF4D881  ; XREF OUT: 0xFFF4D881:loc_FFF4D881
loc_FFF4D863:
  ; XREF IN: 0xFFF4D857(Code_Near_Jump), 0xFFF4D87F(Code_Near_Jump)
  FFF4D863  5B66              movu.b  r6, r6
  FFF4D865  6106              cmp     #0, r6
  FFF4D867  201A              beq.b   loc_FFF4D881  ; XREF OUT: 0xFFF4D881:loc_FFF4D881
  FFF4D869  05EAB300          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF4D86D  6011              sub     #1, r1
  FFF4D86F  5F13              movu.w  r1, r3
  FFF4D871  B901              movu.w  0Ch+var_4[sp], r1
  FFF4D873  6602              mov.l   #0, r2
  FFF4D875  EF74              mov.l   r7, r4
  FFF4D877  0529D5FC          bsr.a   sub_FFF1ADA0  ; XREF OUT: 0xFFF1ADA0:sub_FFF1ADA0
  FFF4D87B  9101              mov.w   r1, 0Ch+var_4[sp]
  FFF4D87D  6016              sub     #1, r6
  FFF4D87F  2EE4              bra.b   loc_FFF4D863  ; XREF OUT: 0xFFF4D863:loc_FFF4D863
loc_FFF4D881:
  ; XREF IN: 0xFFF4D861(Code_Near_Jump), 0xFFF4D867(Code_Near_Jump)
  FFF4D881  6040              sub     #4, sp
  FFF4D883  F80500            mov.w   #0, 10h+var_10[sp]
  FFF4D886  710304            add     #10h+var_C, sp, r3
  FFF4D889  710208            add     #10h+var_8, sp, r2
  FFF4D88C  71010C            add     #10h+var_4, sp, r1
  FFF4D88F  EF74              mov.l   r7, r4
  FFF4D891  05039800          bsr.a   sub_FFF57094  ; XREF OUT: 0xFFF57094:sub_FFF57094
  FFF4D895  6240              add     #4, sp
  FFF4D897  6111              cmp     #1, r1
  FFF4D899  2117              bne.b   loc_FFF4D8B0  ; XREF OUT: 0xFFF4D8B0:loc_FFF4D8B0
  FFF4D89B  B901              movu.w  0Ch+var_4[sp], r1
  FFF4D89D  06C50102          cmp     0Ch+var_8[sp].uw, r1
  FFF4D8A1  1D                bne.s   loc_FFF4D8A6  ; XREF OUT: 0xFFF4D8A6:loc_FFF4D8A6
  FFF4D8A2  6118              cmp     #1, r8
  FFF4D8A4  210C              bne.b   loc_FFF4D8B0  ; XREF OUT: 0xFFF4D8B0:loc_FFF4D8B0
loc_FFF4D8A6:
  ; XREF IN: 0xFFF4D8A1(Code_Near_Jump)
  FFF4D8A6  05689900          bsr.a   sub_FFF5720E  ; XREF OUT: 0xFFF5720E:sub_FFF5720E
  FFF4D8AA  05719900          bsr.a   sub_FFF5721B  ; XREF OUT: 0xFFF5721B:sub_FFF5721B
  FFF4D8AE  6619              mov.l   #1, r9
loc_FFF4D8B0:
  ; XREF IN: 0xFFF4D899(Code_Near_Jump), 0xFFF4D8A4(Code_Near_Jump)
  FFF4D8B0  EF91              mov.l   r9, r1
  FFF4D8B2  3F6907            rtsd    #1Ch, r6-r9
