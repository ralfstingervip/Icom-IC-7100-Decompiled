; ============================================================================
; Function: sub_FFF5677A
; Address:  0xFFF5677A - 0xFFF56828 (size=174 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF10376 (sub_FFF10333) [Code_Near_Call]
;   <- 0xFFF56768 (sub_FFF56755) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF1AD69 (sub_FFF1AD69) [Code_Near_Call]
;   -> 0xFFF56AAE (sub_FFF56AAE) [Code_Near_Call]
;   -> 0xFFF56E5D (sub_FFF56E5D) [Code_Near_Call]
;   -> 0xFFF56DD3 (sub_FFF56DD3) [Code_Near_Call]
;   -> 0xFFF5683D (sub_FFF5683D) [Code_Near_Call]
; ============================================================================

sub_FFF5677A:
  ; XREF IN: 0xFFF10376(Code_Near_Call), 0xFFF56768(Code_Near_Call)
  FFF5677A  6E6B              pushm   r6-r11
  FFF5677C  6040              sub     #4, sp
  FFF5677E  FB52C4420000      mov.l   #byte_42C4, r5  ; XREF OUT: 0x000042C4:byte_42C4
  FFF56784  595B6E            movu.b  6Eh[r5], r11
  FFF56787  F80400            mov.b   #0, 4+var_4[sp]
  FFF5678A  610B              cmp     #0, r11
  FFF5678C  3A9700            beq.w   loc_FFF56823  ; XREF OUT: 0xFFF56823:loc_FFF56823
  FFF5678F  EF19              mov.l   r1, r9
  FFF56791  59586D            movu.b  6Dh[r5], r8
  FFF56794  6626              mov.l   #2, r6
  FFF56796  5B17              movu.b  r1, r7
loc_FFF56798:
  ; XREF IN: 0xFFF567C2(Code_Near_Jump)
  FFF56798  6602              mov.l   #0, r2
  FFF5679A  EFB3              mov.l   r11, r3
  FFF5679C  EF81              mov.l   r8, r1
  FFF5679E  EF74              mov.l   r7, r4
  FFF567A0  05C945FC          bsr.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
  FFF567A4  EF18              mov.l   r1, r8
  FFF567A6  711A00            add     #0, r1, r10
  FFF567A9  15                beq.s   loc_FFF567AE  ; XREF OUT: 0xFFF567AE:loc_FFF567AE
  FFF567AA  47BA              cmp     r11, r10
  FFF567AC  210C              bne.b   loc_FFF567B8  ; XREF OUT: 0xFFF567B8:loc_FFF567B8
loc_FFF567AE:
  ; XREF IN: 0xFFF567A9(Code_Near_Jump)
  FFF567AE  6016              sub     #1, r6
  FFF567B0  FD74D701          xor     #1, r7
  FFF567B4  5B66              movu.b  r6, r6
  FFF567B6  5B77              movu.b  r7, r7
loc_FFF567B8:
  ; XREF IN: 0xFFF567AC(Code_Near_Jump)
  FFF567B8  EF81              mov.l   r8, r1
  FFF567BA  39F402            bsr.w   sub_FFF56AAE  ; XREF OUT: 0xFFF56AAE:sub_FFF56AAE
  FFF567BD  6101              cmp     #0, r1
  FFF567BF  15                beq.s   loc_FFF567C4  ; XREF OUT: 0xFFF567C4:loc_FFF567C4
  FFF567C0  6106              cmp     #0, r6
  FFF567C2  21D6              bne.b   loc_FFF56798  ; XREF OUT: 0xFFF56798:loc_FFF56798
loc_FFF567C4:
  ; XREF IN: 0xFFF567BF(Code_Near_Jump)
  FFF567C4  FB32C4420000      mov.l   #byte_42C4, r3  ; XREF OUT: 0x000042C4:byte_42C4
  FFF567CA  453A6D            cmp     6Dh[r3], r10
  FFF567CD  2056              beq.b   loc_FFF56823  ; XREF OUT: 0xFFF56823:loc_FFF56823
  FFF567CF  5B99              movu.b  r9, r9
  FFF567D1  C7386D            mov.b   r8, 6Dh[r3]
  FFF567D4  FB4266D60000      mov.l   #byte_D666, r4  ; XREF OUT: 0x0000D666:byte_D666
  FFF567DA  6109              cmp     #0, r9
  FFF567DC  16                beq.s   loc_FFF567E2  ; XREF OUT: 0xFFF567E2:loc_FFF567E2
  FFF567DD  5845              movu.b  [r4], r5
  FFF567DF  6215              add     #1, r5
  FFF567E1  0D                bra.s   loc_FFF567E6  ; XREF OUT: 0xFFF567E6:loc_FFF567E6
loc_FFF567E2:
  ; XREF IN: 0xFFF567DC(Code_Near_Jump)
  FFF567E2  5845              movu.b  [r4], r5
  FFF567E4  6015              sub     #1, r5
loc_FFF567E6:
  ; XREF IN: 0xFFF567E1(Code_Near_Jump)
  FFF567E6  59326E            movu.b  6Eh[r3], r2
  FFF567E9  C345              mov.b   r5, [r4]
  FFF567EB  EF81              mov.l   r8, r1
  FFF567ED  397006            bsr.w   sub_FFF56E5D  ; XREF OUT: 0xFFF56E5D:sub_FFF56E5D
  FFF567F0  FB12C5420000      mov.l   #byte_42C5, r1  ; XREF OUT: 0x000042C5:byte_42C5
  FFF567F6  441A              cmp     [r1], r10
  FFF567F8  2023              beq.b   loc_FFF5681B  ; XREF OUT: 0xFFF5681B:loc_FFF5681B
  FFF567FA  451A01            cmp     1[r1], r10
  FFF567FD  201E              beq.b   loc_FFF5681B  ; XREF OUT: 0xFFF5681B:loc_FFF5681B
  FFF567FF  451A02            cmp     2[r1], r10
  FFF56802  2019              beq.b   loc_FFF5681B  ; XREF OUT: 0xFFF5681B:loc_FFF5681B
  FFF56804  451A03            cmp     3[r1], r10
  FFF56807  2014              beq.b   loc_FFF5681B  ; XREF OUT: 0xFFF5681B:loc_FFF5681B
  FFF56809  FB32C4420000      mov.l   #byte_42C4, r3  ; XREF OUT: 0x000042C4:byte_42C4
  FFF5680F  59326D            movu.b  6Dh[r3], r2
  FFF56812  F80401            mov.b   #1, 4+var_4[sp]
  FFF56815  39BE05            bsr.w   sub_FFF56DD3  ; XREF OUT: 0xFFF56DD3:sub_FFF56DD3
  FFF56818  392500            bsr.w   sub_FFF5683D  ; XREF OUT: 0xFFF5683D:sub_FFF5683D
loc_FFF5681B:
  ; XREF IN: 0xFFF567F8(Code_Near_Jump), 0xFFF567FD(Code_Near_Jump), 0xFFF56802(Code_Near_Jump), 0xFFF56807(Code_Near_Jump)
  FFF5681B  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF56821  F054              bset    #4, [r5].b
loc_FFF56823:
  ; XREF IN: 0xFFF5678C(Code_Near_Jump), 0xFFF567CD(Code_Near_Jump)
  FFF56823  5801              movu.b  4+var_4[sp], r1
  FFF56825  3F6B07            rtsd    #1Ch, r6-r11
