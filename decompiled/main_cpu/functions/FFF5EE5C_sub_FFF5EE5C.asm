; ============================================================================
; Function: sub_FFF5EE5C
; Address:  0xFFF5EE5C - 0xFFF5EED2 (size=118 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F755 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF5EB51 (sub_FFF5EB51) [Code_Near_Call]
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF613DD (sub_FFF613DD) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
;   -> 0xFFF5EC97 (sub_FFF5EC97) [Code_Near_Call]
;   -> 0xFFF5ED70 (sub_FFF5ED70) [Code_Near_Call]
; ============================================================================

sub_FFF5EE5C:
  ; XREF IN: 0xFFF5F755(Code_Near_Call)
  FFF5EE5C  7EA6              push.l  r6
  FFF5EE5E  7100C4            add     #-3Ch, sp, sp
  FFF5EE61  39F0FC            bsr.w   sub_FFF5EB51  ; XREF OUT: 0xFFF5EB51:sub_FFF5EB51
  FFF5EE64  EF16              mov.l   r1, r6
  FFF5EE66  6101              cmp     #0, r1
  FFF5EE68  2065              beq.b   loc_FFF5EECD  ; XREF OUT: 0xFFF5EECD:loc_FFF5EECD
  FFF5EE6A  FB4226160100      mov.l   #byte_11626, r4  ; XREF OUT: 0x00011626:byte_11626
  FFF5EE70  5845              movu.b  [r4], r5
  FFF5EE72  6115              cmp     #1, r5
  FFF5EE74  2011              beq.b   loc_FFF5EE85  ; XREF OUT: 0xFFF5EE85:loc_FFF5EE85
  FFF5EE76  6125              cmp     #2, r5
  FFF5EE78  2116              bne.b   loc_FFF5EE8E  ; XREF OUT: 0xFFF5EE8E:loc_FFF5EE8E
  FFF5EE7A  FB4225160100      mov.l   #byte_11625, r4  ; XREF OUT: 0x00011625:byte_11625
  FFF5EE80  5845              movu.b  [r4], r5
  FFF5EE82  6115              cmp     #1, r5
  FFF5EE84  1A                bne.s   loc_FFF5EE8E  ; XREF OUT: 0xFFF5EE8E:loc_FFF5EE8E
loc_FFF5EE85:
  ; XREF IN: 0xFFF5EE74(Code_Near_Jump)
  FFF5EE85  FB4208160100      mov.l   #byte_11608, r4  ; XREF OUT: 0x00011608:byte_11608
  FFF5EE8B  F84400            mov.b   #0, [r4]
loc_FFF5EE8E:
  ; XREF IN: 0xFFF5EE78(Code_Near_Jump), 0xFFF5EE84(Code_Near_Jump)
  FFF5EE8E  EF01              mov.l   sp, r1
  FFF5EE90  396ADF            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5EE93  FB4210150000      mov.l   #byte_1510, r4  ; XREF OUT: 0x00001510:byte_1510
  FFF5EE99  E44003            mov.l   [r4], 3Ch+var_30[sp]
  FFF5EE9C  EF03              mov.l   sp, r3
  FFF5EE9E  710238            add     #3Ch+var_4, sp, r2
  FFF5EEA1  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5EEA7  393625            bsr.w   sub_FFF613DD  ; XREF OUT: 0xFFF613DD:sub_FFF613DD
  FFF5EEAA  754244            mov.l   #44h, r2 ; 'D'
  FFF5EEAD  39B1E0            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5EEB0  711600            add     #0, r1, r6
  FFF5EEB3  211A              bne.b   loc_FFF5EECD  ; XREF OUT: 0xFFF5EECD:loc_FFF5EECD
  FFF5EEB5  AB81              mov.l   3Ch+var_4[sp], r1
  FFF5EEB7  39E0FD            bsr.w   sub_FFF5EC97  ; XREF OUT: 0xFFF5EC97:sub_FFF5EC97
  FFF5EEBA  FB42A8160100      mov.l   #byte_116A8, r4  ; XREF OUT: 0x000116A8:byte_116A8
  FFF5EEC0  5845              movu.b  [r4], r5
  FFF5EEC2  EF16              mov.l   r1, r6
  FFF5EEC4  6115              cmp     #1, r5
  FFF5EEC6  1C                bne.s   loc_FFF5EECA  ; XREF OUT: 0xFFF5EECA:loc_FFF5EECA
  FFF5EEC7  6606              mov.l   #0, r6
  FFF5EEC9  0C                bra.s   loc_FFF5EECD  ; XREF OUT: 0xFFF5EECD:loc_FFF5EECD
loc_FFF5EECA:
  ; XREF IN: 0xFFF5EEC6(Code_Near_Jump)
  FFF5EECA  39A6FE            bsr.w   sub_FFF5ED70  ; XREF OUT: 0xFFF5ED70:sub_FFF5ED70
loc_FFF5EECD:
  ; XREF IN: 0xFFF5EE68(Code_Near_Jump), 0xFFF5EEB3(Code_Near_Jump), 0xFFF5EEC9(Code_Near_Jump)
  FFF5EECD  EF61              mov.l   r6, r1
  FFF5EECF  3F6610            rtsd    #40h, r6-r6
