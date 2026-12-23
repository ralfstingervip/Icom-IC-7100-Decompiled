; ============================================================================
; Function: sub_FFF62277
; Address:  0xFFF62277 - 0xFFF622F0 (size=154 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF62275 (sub_FFF65E6F) [Code_Near_Jump]
;   <- 0xFFF65E3B (sub_FFF65DE6) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF620A7 (sub_FFF620A7) [Code_Near_Call]
;   -> 0xFFF61F0F (sub_FFF61F0F) [Code_Near_Call]
;   -> 0xFFF61F85 (sub_FFF61F85) [Code_Near_Call]
;   -> 0xFFF61FCA (sub_FFF61FCA) [Code_Near_Call]
;   -> 0xFFF61E86 (sub_FFF61E86) [Code_Near_Call]
;   -> 0xFFF61EDB (sub_FFF61EDB) [Code_Near_Call]
;   -> 0xFFF61FDE (sub_FFF61FDE) [Code_Near_Call]
;   -> 0xFFF62086 (sub_FFF62086) [Code_Near_Call]
;   -> 0xFFF6215A (sub_FFF6215A) [Code_Near_Call]
;   -> 0xFFF621BF (sub_FFF621BF) [Code_Near_Call]
;   -> 0xFFF62218 (sub_FFF62218) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CEE9: '------.-m'
; ============================================================================

; --- Chunk 0xFFF62277..0xFFF622F0 ---
sub_FFF62277:
  ; XREF IN: 0xFFF65E3B(Code_Near_Call)
  FFF62277  6E69              pushm   r6-r9
  FFF62279  EF29              mov.l   r2, r9
  FFF6227B  A83A              mov.l   4[r3], r2
  FFF6227D  EF48              mov.l   r4, r8
  FFF6227F  EF36              mov.l   r3, r6
  FFF62281  EF17              mov.l   r1, r7
  FFF62283  398CFC            bsr.w   sub_FFF61F0F  ; XREF OUT: 0xFFF61F0F:sub_FFF61F0F
  FFF62286  B0EC              movu.b  3[r6], r4
  FFF62288  B0E3              movu.b  2[r6], r3
  FFF6228A  A86A              mov.l   4[r6], r2
  FFF6228C  71710B            add     #0Bh, r7, r1
  FFF6228F  39F6FC            bsr.w   sub_FFF61F85  ; XREF OUT: 0xFFF61F85:sub_FFF61F85
  FFF62292  5862              movu.b  [r6], r2
  FFF62294  717112            add     #12h, r7, r1
  FFF62297  3933FD            bsr.w   sub_FFF61FCA  ; XREF OUT: 0xFFF61FCA:sub_FFF61FCA
  FFF6229A  717115            add     #15h, r7, r1
  FFF6229D  EF92              mov.l   r9, r2
  FFF6229F  EF83              mov.l   r8, r3
  FFF622A1  39E5FB            bsr.w   sub_FFF61E86  ; XREF OUT: 0xFFF61E86:sub_FFF61E86
  FFF622A4  718203            add     #3, r8, r2
  FFF622A7  717120            add     #20h, r7, r1 ; ' '
  FFF622AA  3931FC            bsr.w   sub_FFF61EDB  ; XREF OUT: 0xFFF61EDB:sub_FFF61EDB
  FFF622AD  71630C            add     #0Ch, r6, r3
  FFF622B0  716208            add     #8, r6, r2
  FFF622B3  717129            add     #29h, r7, r1 ; ')'
  FFF622B6  3928FD            bsr.w   sub_FFF61FDE  ; XREF OUT: 0xFFF61FDE:sub_FFF61FDE
  FFF622B9  A962              mov.l   10h[r6], r2
  FFF622BB  717142            add     #42h, r7, r1 ; 'B'
  FFF622BE  39C8FD            bsr.w   sub_FFF62086  ; XREF OUT: 0xFFF62086:sub_FFF62086
  FFF622C1  71641C            add     #1Ch, r6, r4
  FFF622C4  716314            add     #14h, r6, r3
  FFF622C7  717255            add     #55h, r7, r2 ; 'U'
  FFF622CA  71714C            add     #4Ch, r7, r1 ; 'L'
  FFF622CD  398DFE            bsr.w   sub_FFF6215A  ; XREF OUT: 0xFFF6215A:sub_FFF6215A
  FFF622D0  B06B              movu.b  1[r6], r3
  FFF622D2  5862              movu.b  [r6], r2
  FFF622D4  71715E            add     #5Eh, r7, r1 ; '^'
  FFF622D7  39E8FE            bsr.w   sub_FFF621BF  ; XREF OUT: 0xFFF621BF:sub_FFF621BF
  FFF622DA  716328            add     #28h, r6, r3 ; '('
  FFF622DD  716224            add     #24h, r6, r2 ; '$'
  FFF622E0  717164            add     #64h, r7, r1 ; 'd'
  FFF622E3  3935FF            bsr.w   sub_FFF62218  ; XREF OUT: 0xFFF62218:sub_FFF62218
  FFF622E6  AAEA              mov.l   2Ch[r6], r2
  FFF622E8  71717D            add     #7Dh, r7, r1 ; '}'
  FFF622EB  6F69              popm    r6-r9
  FFF622ED  3862FF            bra.w   loc_FFF6224F  ; XREF OUT: 0xFFF6224F:loc_FFF6224F
; --- Chunk 0xFFF6224F..0xFFF62270 ---
loc_FFF6224F:
  ; XREF IN: 0xFFF62275(Code_Near_Jump), 0xFFF622ED(Code_Near_Jump)
  FFF6224F  6E67              pushm   r6-r7
  FFF62251  EF27              mov.l   r2, r7
  FFF62253  FB22E9CEF9FF      mov.l   #aM_3, r2; "------.-m"  ; XREF OUT: 0xFFF9CEE9:aM_3
  FFF62259  6693              mov.l   #9, r3
  FFF6225B  EF16              mov.l   r1, r6
  FFF6225D  7F8F              smovf
  FFF6225F  7407FFFFFF7F      cmp     #7FFFFFFFh, r7
  FFF62265  10                beq.s   loc_FFF6226D  ; XREF OUT: 0xFFF6226D:loc_FFF6226D
  FFF62266  EF61              mov.l   r6, r1
  FFF62268  EF72              mov.l   r7, r2
  FFF6226A  393DFE            bsr.w   sub_FFF620A7  ; XREF OUT: 0xFFF620A7:sub_FFF620A7
loc_FFF6226D:
  ; XREF IN: 0xFFF62265(Code_Near_Jump)
  FFF6226D  3F6702            rtsd    #8, r6-r7
