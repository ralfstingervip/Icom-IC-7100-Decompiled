; ============================================================================
; Function: sub_FFF3104F
; Address:  0xFFF3104F - 0xFFF310B5 (size=102 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF310E5 (sub_FFF310B5) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF30F8C (sub_FFF30F8C) [Code_Near_Call]
;   -> 0xFFF30FF1 (sub_FFF30FF1) [Code_Near_Call]
; ============================================================================

sub_FFF3104F:
  ; XREF IN: 0xFFF310E5(Code_Near_Call)
  FFF3104F  6E69              pushm   r6-r9
  FFF31051  EF37              mov.l   r3, r7
  FFF31053  EF29              mov.l   r2, r9
  FFF31055  EF16              mov.l   r1, r6
  FFF31057  FB2294C8F9FF      mov.l   #unk_FFF9C894, r2  ; XREF OUT: 0xFFF9C894:unk_FFF9C894
  FFF3105D  6633              mov.l   #3, r3
  FFF3105F  EF71              mov.l   r7, r1
  FFF31061  EF48              mov.l   r4, r8
  FFF31063  0598A504          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF31067  6101              cmp     #0, r1
  FFF31069  2014              beq.b   loc_FFF3107D  ; XREF OUT: 0xFFF3107D:loc_FFF3107D
  FFF3106B  FB2294C8F9FF      mov.l   #unk_FFF9C894, r2  ; XREF OUT: 0xFFF9C894:unk_FFF9C894
  FFF31071  6633              mov.l   #3, r3
  FFF31073  EF81              mov.l   r8, r1
  FFF31075  0586A504          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF31079  6101              cmp     #0, r1
  FFF3107B  2125              bne.b   loc_FFF310A0  ; XREF OUT: 0xFFF310A0:loc_FFF310A0
loc_FFF3107D:
  ; XREF IN: 0xFFF31069(Code_Near_Jump)
  FFF3107D  EF61              mov.l   r6, r1
  FFF3107F  66A3              mov.l   #0Ah, r3
  FFF31081  754214            mov.l   #14h, r2
  FFF31084  7F88              sstr.b
  FFF31086  3C642F            mov.b   #2Fh, 4[r6] ; '/'
  FFF31089  3C672F            mov.b   #2Fh, 7[r6] ; '/'
  FFF3108C  EF91              mov.l   r9, r1
  FFF3108E  6683              mov.l   #8, r3
  FFF31090  754214            mov.l   #14h, r2
  FFF31093  7F88              sstr.b
  FFF31095  F994023A          mov.b   #3Ah, 2[r9] ; ':'
  FFF31099  F994053A          mov.b   #3Ah, 5[r9] ; ':'
  FFF3109D  3F6904            rtsd    #10h, r6-r9
loc_FFF310A0:
  ; XREF IN: 0xFFF3107B(Code_Near_Jump)
  FFF310A0  EF61              mov.l   r6, r1
  FFF310A2  EF72              mov.l   r7, r2
  FFF310A4  39E8FE            bsr.w   sub_FFF30F8C  ; XREF OUT: 0xFFF30F8C:sub_FFF30F8C
  FFF310A7  6614              mov.l   #1, r4
  FFF310A9  EF43              mov.l   r4, r3
  FFF310AB  EF91              mov.l   r9, r1
  FFF310AD  EF82              mov.l   r8, r2
  FFF310AF  3942FF            bsr.w   sub_FFF30FF1  ; XREF OUT: 0xFFF30FF1:sub_FFF30FF1
  FFF310B2  3F6904            rtsd    #10h, r6-r9
