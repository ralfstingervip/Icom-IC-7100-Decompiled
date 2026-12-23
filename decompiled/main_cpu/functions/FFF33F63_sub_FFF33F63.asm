; ============================================================================
; Function: sub_FFF33F63
; Address:  0xFFF33F63 - 0xFFF34034 (size=209 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34103 (sub_FFF34034) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF2BE7B (sub_FFF2BE7B) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF1AD00 (sub_FFF1AD00) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; ============================================================================

sub_FFF33F63:
  ; XREF IN: 0xFFF34103(Code_Near_Call)
  FFF33F63  6E69              pushm   r6-r9
  FFF33F65  60C0              sub     #0Ch, sp
  FFF33F67  FB3A100E          mov.l   #0E10h, r3
  FFF33F6B  EF25              mov.l   r2, r5
  FFF33F6D  FC2735            divu    r3, r5
  FFF33F70  4F35              mul     r3, r5
  FFF33F72  FF0452            sub     r5, r2, r4
  FFF33F75  FD74943C          divu    #3Ch, r4 ; '<'
  FFF33F79  FC2732            divu    r3, r2
  FFF33F7C  EF19              mov.l   r1, r9
  FFF33F7E  8204              mov.b   r4, 0Ch+var_4[sp]
  FFF33F80  EF01              mov.l   sp, r1
  FFF33F82  5F22              movu.w  r2, r2
  FFF33F84  055E6AFE          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF33F88  EF02              mov.l   sp, r2
  FFF33F8A  710104            add     #0Ch+var_8, sp, r1
  FFF33F8D  6623              mov.l   #2, r3
  FFF33F8F  05436DFE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF33F93  6606              mov.l   #0, r6
  FFF33F95  710404            add     #0Ch+var_8, sp, r4
  FFF33F98  EF63              mov.l   r6, r3
  FFF33F9A  6642              mov.l   #4, r2
  FFF33F9C  FF2796            add     r9, r6, r7
  FFF33F9F  EF68              mov.l   r6, r8
loc_FFF33FA1:
  ; XREF IN: 0xFFF33FC0(Code_Near_Jump)
  FFF33FA1  5845              movu.b  [r4], r5
  FFF33FA3  755530            cmp     #30h, r5 ; '0'
  FFF33FA6  19                bne.s   loc_FFF33FAF  ; XREF OUT: 0xFFF33FAF:loc_FFF33FAF
  FFF33FA7  6133              cmp     #3, r3
  FFF33FA9  2806              bge.b   loc_FFF33FAF  ; XREF OUT: 0xFFF33FAF:loc_FFF33FAF
  FFF33FAB  6108              cmp     #0, r8
  FFF33FAD  200D              beq.b   loc_FFF33FBA  ; XREF OUT: 0xFFF33FBA:loc_FFF33FBA
loc_FFF33FAF:
  ; XREF IN: 0xFFF33FA6(Code_Near_Jump), 0xFFF33FA9(Code_Near_Jump)
  FFF33FAF  6216              add     #1, r6
  FFF33FB1  5B66              movu.b  r6, r6
  FFF33FB3  C375              mov.b   r5, [r7]
  FFF33FB5  FF2796            add     r9, r6, r7
  FFF33FB8  6618              mov.l   #1, r8
loc_FFF33FBA:
  ; XREF IN: 0xFFF33FAD(Code_Near_Jump)
  FFF33FBA  6213              add     #1, r3
  FFF33FBC  6214              add     #1, r4
  FFF33FBE  6012              sub     #1, r2
  FFF33FC0  21E1              bne.b   loc_FFF33FA1  ; XREF OUT: 0xFFF33FA1:loc_FFF33FA1
  FFF33FC2  05B97EFF          bsr.a   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF33FC6  6101              cmp     #0, r1
  FFF33FC8  2112              bne.b   loc_FFF33FDA  ; XREF OUT: 0xFFF33FDA:loc_FFF33FDA
  FFF33FCA  FB22DFEBF9FF      mov.l   #aH_0, r2; "h"  ; XREF OUT: 0xFFF9EBDF:aH_0
  FFF33FD0  EF71              mov.l   r7, r1
  FFF33FD2  05356BFE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF33FD6  6216              add     #1, r6
  FFF33FD8  2E10              bra.b   loc_FFF33FE8  ; XREF OUT: 0xFFF33FE8:loc_FFF33FE8
loc_FFF33FDA:
  ; XREF IN: 0xFFF33FC8(Code_Near_Jump)
  FFF33FDA  FB22E1EBF9FF      mov.l   #unk_FFF9EBE1, r2  ; XREF OUT: 0xFFF9EBE1:unk_FFF9EBE1
  FFF33FE0  EF71              mov.l   r7, r1
  FFF33FE2  05256BFE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF33FE6  6246              add     #4, r6
loc_FFF33FE8:
  ; XREF IN: 0xFFF33FD8(Code_Near_Jump)
  FFF33FE8  5B66              movu.b  r6, r6
  FFF33FEA  710208            add     #0Ch+var_4, sp, r2
  FFF33FED  FF2196            add     r9, r6, r1
  FFF33FF0  6613              mov.l   #1, r3
  FFF33FF2  050E6DFE          bsr.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
  FFF33FF6  6226              add     #2, r6
  FFF33FF8  05837EFF          bsr.a   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF33FFC  5B66              movu.b  r6, r6
  FFF33FFE  6101              cmp     #0, r1
  FFF34000  2113              bne.b   loc_FFF34013  ; XREF OUT: 0xFFF34013:loc_FFF34013
  FFF34002  FB222BEAF9FF      mov.l   #aM_2, r2; "m"  ; XREF OUT: 0xFFF9EA2B:aM_2
  FFF34008  FF2196            add     r9, r6, r1
  FFF3400B  05FC6AFE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF3400F  6216              add     #1, r6
  FFF34011  2E11              bra.b   loc_FFF34022  ; XREF OUT: 0xFFF34022:loc_FFF34022
loc_FFF34013:
  ; XREF IN: 0xFFF34000(Code_Near_Jump)
  FFF34013  FB22E6EBF9FF      mov.l   #unk_FFF9EBE6, r2  ; XREF OUT: 0xFFF9EBE6:unk_FFF9EBE6
  FFF34019  FF2196            add     r9, r6, r1
  FFF3401C  05EB6AFE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF34020  6226              add     #2, r6
loc_FFF34022:
  ; XREF IN: 0xFFF34011(Code_Near_Jump)
  FFF34022  66F4              mov.l   #0Fh, r4
  FFF34024  754330            mov.l   #30h, r3 ; '0'
  FFF34027  66B2              mov.l   #0Bh, r2
  FFF34029  EF91              mov.l   r9, r1
  FFF3402B  052840FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF3402F  5B61              movu.b  r6, r1
  FFF34031  3F6907            rtsd    #1Ch, r6-r9
