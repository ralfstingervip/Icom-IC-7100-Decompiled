; ============================================================================
; Function: sub_FFF65E6F
; Address:  0xFFF65E6F - 0xFFF65E99 (size=82 bytes, chunks=3)
; Callers (1):
;   <- 0xFFF67361 (sub_FFF67337) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF6224F (sub_FFF62277) [Code_Near_Jump]
;   -> 0xFFF621B1 (sub_FFF621B1) [Code_Near_Call]
;   -> 0xFFF6220F (sub_FFF6220F) [Code_Near_Call]
;   -> 0xFFF62244 (sub_FFF62244) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF65E6F..0xFFF65E99 ---
sub_FFF65E6F:
  ; XREF IN: 0xFFF67361(Code_Near_Call)
  FFF65E6F  6E67              pushm   r6-r7
  FFF65E71  71270C            add     #0Ch, r2, r7
  FFF65E74  711632            add     #32h, r1, r6 ; '2'
  FFF65E77  EF72              mov.l   r7, r2
  FFF65E79  EF61              mov.l   r6, r1
  FFF65E7B  0536C3FF          bsr.a   sub_FFF621B1  ; XREF OUT: 0xFFF621B1:sub_FFF621B1
  FFF65E7F  EF72              mov.l   r7, r2
  FFF65E81  EF61              mov.l   r6, r1
  FFF65E83  058CC3FF          bsr.a   sub_FFF6220F  ; XREF OUT: 0xFFF6220F:sub_FFF6220F
  FFF65E87  EF72              mov.l   r7, r2
  FFF65E89  EF61              mov.l   r6, r1
  FFF65E8B  05B9C3FF          bsr.a   sub_FFF62244  ; XREF OUT: 0xFFF62244:sub_FFF62244
  FFF65E8F  EF72              mov.l   r7, r2
  FFF65E91  EF61              mov.l   r6, r1
  FFF65E93  6F67              popm    r6-r7
  FFF65E95  04DBC3FF          bra.a   loc_FFF62270  ; XREF OUT: 0xFFF62270:loc_FFF62270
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
; --- Chunk 0xFFF62270..0xFFF62277 ---
loc_FFF62270:
  ; XREF IN: 0xFFF65E95(Code_Near_Jump)
  FFF62270  AAAA              mov.l   2Ch[r2], r2
  FFF62272  71117D            add     #7Dh, r1, r1 ; '}'
  FFF62275  2EDA              bra.b   loc_FFF6224F  ; XREF OUT: 0xFFF6224F:loc_FFF6224F
