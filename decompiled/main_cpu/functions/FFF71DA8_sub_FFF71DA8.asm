; ============================================================================
; Function: sub_FFF71DA8
; Address:  0xFFF71DA8 - 0xFFF71E16 (size=110 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF71E65 (sub_FFF71E5A) [Code_Near_Call]
;   <- 0xFFF730C5 (sub_FFF730B0) [Code_Near_Call]
;   <- 0xFFF7422C (sub_FFF7420A) [Code_Near_Call]
;   <- 0xFFF74EDB (sub_FFF74EB4) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9F638: " .$%'-_@~`!(){}^#&"
;   0xFFF9F64B: '+,;=[]'
; ============================================================================

sub_FFF71DA8:
  ; XREF IN: 0xFFF71E65(Code_Near_Call), 0xFFF730C5(Code_Near_Call), 0xFFF7422C(Code_Near_Call), 0xFFF74EDB(Code_Near_Call)
  FFF71DA8  75431A            mov.l   #1Ah, r3
  FFF71DAB  FB12D72B0100      mov.l   #byte_12BD7, r1  ; XREF OUT: 0x00012BD7:byte_12BD7
  FFF71DB1  EF32              mov.l   r3, r2
  FFF71DB3  711461            add     #61h, r1, r4 ; 'a'
loc_FFF71DB6:
  ; XREF IN: 0xFFF71DBF(Code_Near_Jump)
  FFF71DB6  5845              movu.b  [r4], r5
  FFF71DB8  6535              or      #3, r5
  FFF71DBA  FD2045            mov.b   r5, [r4+]
  FFF71DBD  6012              sub     #1, r2
  FFF71DBF  21F7              bne.b   loc_FFF71DB6  ; XREF OUT: 0xFFF71DB6:loc_FFF71DB6
  FFF71DC1  711441            add     #41h, r1, r4 ; 'A'
loc_FFF71DC4:
  ; XREF IN: 0xFFF71DCD(Code_Near_Jump)
  FFF71DC4  5845              movu.b  [r4], r5
  FFF71DC6  6535              or      #3, r5
  FFF71DC8  FD2045            mov.b   r5, [r4+]
  FFF71DCB  6013              sub     #1, r3
  FFF71DCD  21F7              bne.b   loc_FFF71DC4  ; XREF OUT: 0xFFF71DC4:loc_FFF71DC4
  FFF71DCF  66A3              mov.l   #0Ah, r3
  FFF71DD1  711430            add     #30h, r1, r4 ; '0'
loc_FFF71DD4:
  ; XREF IN: 0xFFF71DDD(Code_Near_Jump)
  FFF71DD4  5845              movu.b  [r4], r5
  FFF71DD6  6535              or      #3, r5
  FFF71DD8  FD2045            mov.b   r5, [r4+]
  FFF71DDB  6013              sub     #1, r3
  FFF71DDD  21F7              bne.b   loc_FFF71DD4  ; XREF OUT: 0xFFF71DD4:loc_FFF71DD4
  FFF71DDF  FB3238F6F9FF      mov.l   #asc_FFF9F638, r3; " .$%'-_@~`!(){}^#&"  ; XREF OUT: 0xFFF9F638:asc_FFF9F638
  FFF71DE5  2E0D              bra.b   loc_FFF71DF2  ; XREF OUT: 0xFFF71DF2:loc_FFF71DF2
loc_FFF71DE7:
  ; XREF IN: 0xFFF71DFC(Code_Near_Jump)
  FFF71DE7  FF2415            add     r1, r5, r4
  FFF71DEA  5845              movu.b  [r4], r5
  FFF71DEC  6213              add     #1, r3
  FFF71DEE  6535              or      #3, r5
  FFF71DF0  C345              mov.b   r5, [r4]
loc_FFF71DF2:
  ; XREF IN: 0xFFF71DE5(Code_Near_Jump)
  FFF71DF2  5835              movu.b  [r3], r5
  FFF71DF4  FB424BF6F9FF      mov.l   #asc_FFF9F64B, r4; "+,;=[]"  ; XREF OUT: 0xFFF9F64B:asc_FFF9F64B
  FFF71DFA  6105              cmp     #0, r5
  FFF71DFC  21EB              bne.b   loc_FFF71DE7  ; XREF OUT: 0xFFF71DE7:loc_FFF71DE7
  FFF71DFE  08                bra.s   loc_FFF71E06  ; XREF OUT: 0xFFF71E06:loc_FFF71E06
loc_FFF71DFF:
  ; XREF IN: 0xFFF71E0A(Code_Near_Jump)
  FFF71DFF  FF2513            add     r1, r3, r5
  FFF71E02  F051              bset    #1, [r5].b
  FFF71E04  6214              add     #1, r4
loc_FFF71E06:
  ; XREF IN: 0xFFF71DFE(Code_Near_Jump)
  FFF71E06  5843              movu.b  [r4], r3
  FFF71E08  6103              cmp     #0, r3
  FFF71E0A  21F5              bne.b   loc_FFF71DFF  ; XREF OUT: 0xFFF71DFF:loc_FFF71DFF
  FFF71E0C  FB42D42B0000      mov.l   #byte_2BD4, r4  ; XREF OUT: 0x00002BD4:byte_2BD4
  FFF71E12  F84601            mov.l   #1, [r4]
  FFF71E15  02                rts
