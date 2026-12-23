; ============================================================================
; Function: sub_FFF7A5F7
; Address:  0xFFF7A5F7 - 0xFFF7A63D (size=70 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF7A64F (sub_FFF7A63D) [Code_Near_Call]
;   <- 0xFFF7A6AC (sub_FFF7A680) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF7A5F4 (sub_FFF7A5F4) [Code_Near_Call]
;   -> 0xFFF7A5CD (sub_FFF7A5CD) [Code_Near_Call]
;   -> 0xFFF78395 (sub_FFF78395) [Code_Near_Call]
; ============================================================================

sub_FFF7A5F7:
  ; XREF IN: 0xFFF7A64F(Code_Near_Call), 0xFFF7A6AC(Code_Near_Call)
  FFF7A5F7  6E67              pushm   r6-r7
  FFF7A5F9  EF17              mov.l   r1, r7
  FFF7A5FB  39F9FF            bsr.w   sub_FFF7A5F4  ; XREF OUT: 0xFFF7A5F4:sub_FFF7A5F4
  FFF7A5FE  6101              cmp     #0, r1
  FFF7A600  213A              bne.b   loc_FFF7A63A  ; XREF OUT: 0xFFF7A63A:loc_FFF7A63A
  FFF7A602  EF71              mov.l   r7, r1
  FFF7A604  39C9FF            bsr.w   sub_FFF7A5CD  ; XREF OUT: 0xFFF7A5CD:sub_FFF7A5CD
  FFF7A607  711600            add     #0, r1, r6
  FFF7A60A  18                bne.s   loc_FFF7A612  ; XREF OUT: 0xFFF7A612:loc_FFF7A612
  FFF7A60B  FB1AFAB9          mov.l   #-4606h, r1
  FFF7A60F  3F6702            rtsd    #8, r6-r7
loc_FFF7A612:
  ; XREF IN: 0xFFF7A60A(Code_Near_Jump)
  FFF7A612  A8E4              mov.l   8[r6], r4
  FFF7A614  A86A              mov.l   4[r6], r2
  FFF7A616  FB3224FAF9FF      mov.l   #unk_FFF9FA24, r3  ; XREF OUT: 0xFFF9FA24:unk_FFF9FA24
  FFF7A61C  EF71              mov.l   r7, r1
  FFF7A61E  0577DDFF          bsr.a   sub_FFF78395  ; XREF OUT: 0xFFF78395:sub_FFF78395
  FFF7A622  7601FBB9          cmp     #-4605h, r1
  FFF7A626  2114              bne.b   loc_FFF7A63A  ; XREF OUT: 0xFFF7A63A:loc_FFF7A63A
  FFF7A628  A8E4              mov.l   8[r6], r4
  FFF7A62A  A86A              mov.l   4[r6], r2
  FFF7A62C  7814              bset    #1, r4
  FFF7A62E  FB3224FAF9FF      mov.l   #unk_FFF9FA24, r3  ; XREF OUT: 0xFFF9FA24:unk_FFF9FA24
  FFF7A634  EF71              mov.l   r7, r1
  FFF7A636  055FDDFF          bsr.a   sub_FFF78395  ; XREF OUT: 0xFFF78395:sub_FFF78395
loc_FFF7A63A:
  ; XREF IN: 0xFFF7A600(Code_Near_Jump), 0xFFF7A626(Code_Near_Jump)
  FFF7A63A  3F6702            rtsd    #8, r6-r7
