; ============================================================================
; Function: sub_FFF33EE9
; Address:  0xFFF33EE9 - 0xFFF33F63 (size=122 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF340DE (sub_FFF34034) [Code_Near_Call]
;   <- 0xFFF340ED (sub_FFF34034) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; ============================================================================

sub_FFF33EE9:
  ; XREF IN: 0xFFF340DE(Code_Near_Call), 0xFFF340ED(Code_Near_Call)
  FFF33EE9  6E68              pushm   r6-r8
  FFF33EEB  60C0              sub     #0Ch, sp
  FFF33EED  EF18              mov.l   r1, r8
  FFF33EEF  EF01              mov.l   sp, r1
  FFF33EF1  6633              mov.l   #3, r3
  FFF33EF3  05176BFE          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF33EF7  EF02              mov.l   sp, r2
  FFF33EF9  710104            add     #0Ch+var_8, sp, r1
  FFF33EFC  6633              mov.l   #3, r3
  FFF33EFE  6606              mov.l   #0, r6
  FFF33F00  05D26DFE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF33F04  EF63              mov.l   r6, r3
  FFF33F06  6661              mov.l   #6, r1
  FFF33F08  710204            add     #0Ch+var_8, sp, r2
  FFF33F0B  EF67              mov.l   r6, r7
loc_FFF33F0D:
  ; XREF IN: 0xFFF33F43(Code_Near_Jump)
  FFF33F0D  5825              movu.b  [r2], r5
  FFF33F0F  5B66              movu.b  r6, r6
  FFF33F11  FF2486            add     r8, r6, r4
  FFF33F14  755530            cmp     #30h, r5 ; '0'
  FFF33F17  19                bne.s   loc_FFF33F20  ; XREF OUT: 0xFFF33F20:loc_FFF33F20
  FFF33F18  6143              cmp     #4, r3
  FFF33F1A  2806              bge.b   loc_FFF33F20  ; XREF OUT: 0xFFF33F20:loc_FFF33F20
  FFF33F1C  6107              cmp     #0, r7
  FFF33F1E  201F              beq.b   loc_FFF33F3D  ; XREF OUT: 0xFFF33F3D:loc_FFF33F3D
loc_FFF33F20:
  ; XREF IN: 0xFFF33F17(Code_Near_Jump), 0xFFF33F1A(Code_Near_Jump)
  FFF33F20  6216              add     #1, r6
  FFF33F22  C345              mov.b   r5, [r4]
  FFF33F24  5B66              movu.b  r6, r6
  FFF33F26  6113              cmp     #1, r3
  FFF33F28  18                bne.s   loc_FFF33F30  ; XREF OUT: 0xFFF33F30:loc_FFF33F30
  FFF33F29  75452C            mov.l   #2Ch, r5 ; ','
  FFF33F2C  FE0685            mov.b   r5, [r6, r8]
  FFF33F2F  0A                bra.s   loc_FFF33F39  ; XREF OUT: 0xFFF33F39:loc_FFF33F39
loc_FFF33F30:
  ; XREF IN: 0xFFF33F28(Code_Near_Jump)
  FFF33F30  FF2586            add     r8, r6, r5
  FFF33F33  6143              cmp     #4, r3
  FFF33F35  1E                bne.s   loc_FFF33F3B  ; XREF OUT: 0xFFF33F3B:loc_FFF33F3B
  FFF33F36  F8542E            mov.b   #2Eh, [r5] ; '.'
loc_FFF33F39:
  ; XREF IN: 0xFFF33F2F(Code_Near_Jump)
  FFF33F39  6216              add     #1, r6
loc_FFF33F3B:
  ; XREF IN: 0xFFF33F35(Code_Near_Jump)
  FFF33F3B  6617              mov.l   #1, r7
loc_FFF33F3D:
  ; XREF IN: 0xFFF33F1E(Code_Near_Jump)
  FFF33F3D  6213              add     #1, r3
  FFF33F3F  6212              add     #1, r2
  FFF33F41  6011              sub     #1, r1
  FFF33F43  21CA              bne.b   loc_FFF33F0D  ; XREF OUT: 0xFFF33F0D:loc_FFF33F0D
  FFF33F45  5B61              movu.b  r6, r1
  FFF33F47  FB22A7EBF9FF      mov.l   #aMb, r2; "MB"  ; XREF OUT: 0xFFF9EBA7:aMb
  FFF33F4D  4B81              add     r8, r1
  FFF33F4F  05B86BFE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF33F53  66F4              mov.l   #0Fh, r4
  FFF33F55  754330            mov.l   #30h, r3 ; '0'
  FFF33F58  66A2              mov.l   #0Ah, r2
  FFF33F5A  EF81              mov.l   r8, r1
  FFF33F5C  05F740FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF33F60  3F6806            rtsd    #18h, r6-r8
