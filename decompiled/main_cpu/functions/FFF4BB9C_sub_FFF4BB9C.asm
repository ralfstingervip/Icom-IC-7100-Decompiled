; ============================================================================
; Function: sub_FFF4BB9C
; Address:  0xFFF4BB9C - 0xFFF4BC1B (size=127 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF382DC (sub_FFF382D2) [Code_Near_Jump]
;   <- 0xFFF382F6 (sub_FFF382E0) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF4F9C0 (sub_FFF4F9C0) [Code_Near_Call]
;   -> 0xFFF4F9B7 (sub_FFF4F9B7) [Code_Near_Call]
;   -> 0xFFF5AE35 (sub_FFF5AE35) [Code_Near_Call]
;   -> 0xFFF53F50 (sub_FFF53F50) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF53BCF (sub_FFF53BCF) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
; ============================================================================

sub_FFF4BB9C:
  ; XREF IN: 0xFFF382DC(Code_Near_Jump), 0xFFF382F6(Code_Near_Call)
  FFF4BB9C  6E69              pushm   r6-r9
  FFF4BB9E  60C0              sub     #0Ch, sp
  FFF4BBA0  5B15              movu.b  r1, r5
  FFF4BBA2  5B29              movu.b  r2, r9
  FFF4BBA4  6618              mov.l   #1, r8
  FFF4BBA6  6115              cmp     #1, r5
  FFF4BBA8  2110              bne.b   loc_FFF4BBB8  ; XREF OUT: 0xFFF4BBB8:loc_FFF4BBB8
  FFF4BBAA  05163E00          bsr.a   sub_FFF4F9C0  ; XREF OUT: 0xFFF4F9C0:sub_FFF4F9C0
  FFF4BBAE  E301              mov.l   r1, 0Ch+var_C[sp]
  FFF4BBB0  FB62C2340000      mov.l   #byte_34C2, r6  ; XREF OUT: 0x000034C2:byte_34C2
  FFF4BBB6  2E0E              bra.b   loc_FFF4BBC4  ; XREF OUT: 0xFFF4BBC4:loc_FFF4BBC4
loc_FFF4BBB8:
  ; XREF IN: 0xFFF4BBA8(Code_Near_Jump)
  FFF4BBB8  05FF3D00          bsr.a   sub_FFF4F9B7  ; XREF OUT: 0xFFF4F9B7:sub_FFF4F9B7
  FFF4BBBC  E301              mov.l   r1, 0Ch+var_C[sp]
  FFF4BBBE  FB62A6340000      mov.l   #byte_34A6, r6  ; XREF OUT: 0x000034A6:byte_34A6
loc_FFF4BBC4:
  ; XREF IN: 0xFFF4BBB6(Code_Near_Jump)
  FFF4BBC4  5807              movu.b  0Ch+var_C[sp], r7
  FFF4BBC6  6117              cmp     #1, r7
  FFF4BBC8  210D              bne.b   loc_FFF4BBD5  ; XREF OUT: 0xFFF4BBD5:loc_FFF4BBD5
  FFF4BBCA  B80D              movu.w  0Ch+var_A[sp], r5
  FFF4BBCC  710104            add     #0Ch+var_8, sp, r1
  FFF4BBCF  5B52              movu.b  r5, r2
  FFF4BBD1  0564F200          bsr.a   sub_FFF5AE35  ; XREF OUT: 0xFFF5AE35:sub_FFF5AE35
loc_FFF4BBD5:
  ; XREF IN: 0xFFF4BBC8(Code_Near_Jump)
  FFF4BBD5  057B8300          bsr.a   sub_FFF53F50  ; XREF OUT: 0xFFF53F50:sub_FFF53F50
  FFF4BBD9  6101              cmp     #0, r1
  FFF4BBDB  210E              bne.b   loc_FFF4BBE9  ; XREF OUT: 0xFFF4BBE9:loc_FFF4BBE9
  FFF4BBDD  6109              cmp     #0, r9
  FFF4BBDF  2023              beq.b   loc_FFF4BC02  ; XREF OUT: 0xFFF4BC02:loc_FFF4BC02
  FFF4BBE1  6603              mov.l   #0, r3
  FFF4BBE3  6612              mov.l   #1, r2
  FFF4BBE5  6631              mov.l   #3, r1
  FFF4BBE7  2E17              bra.b   loc_FFF4BBFE  ; XREF OUT: 0xFFF4BBFE:loc_FFF4BBFE
loc_FFF4BBE9:
  ; XREF IN: 0xFFF4BBDB(Code_Near_Jump)
  FFF4BBE9  6117              cmp     #1, r7
  FFF4BBEB  211B              bne.b   loc_FFF4BC06  ; XREF OUT: 0xFFF4BC06:loc_FFF4BC06
  FFF4BBED  B1EC              movu.b  7[r6], r4
  FFF4BBEF  45040B            cmp     0Ch+var_1[sp], r4
  FFF4BBF2  2114              bne.b   loc_FFF4BC06  ; XREF OUT: 0xFFF4BC06:loc_FFF4BC06
  FFF4BBF4  6109              cmp     #0, r9
  FFF4BBF6  200C              beq.b   loc_FFF4BC02  ; XREF OUT: 0xFFF4BC02:loc_FFF4BC02
  FFF4BBF8  6603              mov.l   #0, r3
  FFF4BBFA  6612              mov.l   #1, r2
  FFF4BBFC  6621              mov.l   #2, r1
loc_FFF4BBFE:
  ; XREF IN: 0xFFF4BBE7(Code_Near_Jump)
  FFF4BBFE  05B053FC          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF4BC02:
  ; XREF IN: 0xFFF4BBDF(Code_Near_Jump), 0xFFF4BBF6(Code_Near_Jump)
  FFF4BC02  6628              mov.l   #2, r8
  FFF4BC04  2E12              bra.b   loc_FFF4BC16  ; XREF OUT: 0xFFF4BC16:loc_FFF4BC16
loc_FFF4BC06:
  ; XREF IN: 0xFFF4BBEB(Code_Near_Jump), 0xFFF4BBF2(Code_Near_Jump)
  FFF4BC06  6109              cmp     #0, r9
  FFF4BC08  200E              beq.b   loc_FFF4BC16  ; XREF OUT: 0xFFF4BC16:loc_FFF4BC16
  FFF4BC0A  6632              mov.l   #3, r2
  FFF4BC0C  EF61              mov.l   r6, r1
  FFF4BC0E  05C17F00          bsr.a   sub_FFF53BCF  ; XREF OUT: 0xFFF53BCF:sub_FFF53BCF
  FFF4BC12  05CCB7FE          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
loc_FFF4BC16:
  ; XREF IN: 0xFFF4BC04(Code_Near_Jump), 0xFFF4BC08(Code_Near_Jump)
  FFF4BC16  EF81              mov.l   r8, r1
  FFF4BC18  3F6907            rtsd    #1Ch, r6-r9
