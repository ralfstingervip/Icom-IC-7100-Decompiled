; ============================================================================
; Function: sub_FFF10FAE
; Address:  0xFFF10FAE - 0xFFF11025 (size=119 bytes, chunks=1)
; Callers (60):
;   <- 0xFFF0E418 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF111AC (sub_FFF1118A) [Code_Near_Call]
;   <- 0xFFF1FD90 (sub_FFF1FD72) [Code_Near_Call]
;   <- 0xFFF2C7F7 (sub_FFF2C74E) [Code_Near_Call]
;   <- 0xFFF2C80A (sub_FFF2C74E) [Code_Near_Call]
;   <- 0xFFF2C928 (sub_FFF2C904) [Code_Near_Call]
;   <- 0xFFF3455E (sub_FFF3453E) [Code_Near_Jump]
;   <- 0xFFF3459D (sub_FFF3457D) [Code_Near_Jump]
;   <- 0xFFF345DC (sub_FFF345BC) [Code_Near_Jump]
;   <- 0xFFF3460B (sub_FFF345EB) [Code_Near_Jump]
;   <- 0xFFF34B04 (sub_FFF34ACC) [Code_Near_Call]
;   <- 0xFFF38FE4 (sub_FFF38F8E) [Code_Near_Jump]
;   <- 0xFFF39052 (sub_FFF39032) [Code_Near_Jump]
;   <- 0xFFF39096 (sub_FFF39076) [Code_Near_Jump]
;   <- 0xFFF39151 (sub_FFF39142) [Code_Near_Call]
;   <- 0xFFF391BC (sub_FFF3919A) [Code_Near_Jump]
;   <- 0xFFF3B831 (sub_FFF3B80F) [Code_Near_Call]
;   <- 0xFFF3C5FA (sub_FFF3C5CB) [Code_Near_Call]
;   <- 0xFFF3C63E (sub_FFF3C620) [Code_Near_Call]
;   <- 0xFFF3C665 (sub_FFF3C64A) [Code_Near_Call]
;   <- 0xFFF3EF73 (sub_FFF3EF52) [Code_Near_Call]
;   <- 0xFFF46BC5 (sub_FFF46A7B) [Code_Near_Call]
;   <- 0xFFF4BA54 (sub_FFF4B9FF) [Code_Near_Call]
;   <- 0xFFF4BBFE (sub_FFF4BB9C) [Code_Near_Call]
;   <- 0xFFF4C481 (sub_FFF4C433) [Code_Near_Call]
;   <- 0xFFF4C5A1 (sub_FFF4C53A) [Code_Near_Call]
;   <- 0xFFF4CD47 (sub_FFF4CD1B) [Code_Near_Call]
;   <- 0xFFF4CDF9 (sub_FFF4CDCD) [Code_Near_Call]
;   <- 0xFFF50B55 (sub_FFF50B24) [Code_Near_Call]
;   <- 0xFFF50C8E (sub_FFF50C65) [Code_Near_Call]
;   <- 0xFFF511C2 (sub_FFF511AB) [Code_Near_Call]
;   <- 0xFFF51378 (sub_FFF51372) [Code_Near_Jump]
;   <- 0xFFF532C6 (sub_FFF532AD) [Code_Near_Call]
;   <- 0xFFF53316 (sub_FFF532AD) [Code_Near_Call]
;   <- 0xFFF5336B (sub_FFF53336) [Code_Near_Call]
;   <- 0xFFF536D8 (sub_FFF536AF) [Code_Near_Call]
;   <- 0xFFF537D6 (sub_FFF537AD) [Code_Near_Call]
;   <- 0xFFF53B91 (sub_FFF53B7C) [Code_Near_Call]
;   <- 0xFFF53DB5 (sub_FFF53DAF) [Code_Near_Jump]
;   <- 0xFFF550D5 (sub_FFF550BC) [Code_Near_Call]
;   <- 0xFFF55171 (sub_FFF55150) [Code_Near_Call]
;   <- 0xFFF56A51 (sub_FFF569C3) [Code_Near_Call]
;   <- 0xFFF658FB (sub_FFF65898) [Code_Near_Call]
;   <- 0xFFF676FB (sub_FFF6760A) [Code_Near_Call]
;   <- 0xFFF69103 (sub_FFF69080) [Code_Near_Call]
;   <- 0xFFF697A7 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69FC6 (sub_FFF69EFF) [Code_Near_Call]
;   <- 0xFFF6A2B0 (sub_FFF6A226) [Code_Near_Call]
;   <- 0xFFF6A643 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A6AF (sub_FFF6A2BA) [Code_Near_Call]
;   ... (10 more callers)
; Callees (2):
;   -> 0xFFF2BE7B (sub_FFF2BE7B) [Code_Near_Call]
;   -> 0xFFF10F43 (sub_FFF10F43) [Code_Near_Call]
; ============================================================================

sub_FFF10FAE:
  ; XREF IN: 0xFFF0E418(Code_Near_Call), 0xFFF111AC(Code_Near_Call), 0xFFF1FD90(Code_Near_Call), 0xFFF2C7F7(Code_Near_Call), 0xFFF2C80A(Code_Near_Call), 0xFFF2C928(Code_Near_Call), 0xFFF3455E(Code_Near_Jump), 0xFFF3459D(Code_Near_Jump), ... (+52)
  FFF10FAE  6E69              pushm   r6-r9
  FFF10FB0  EF39              mov.l   r3, r9
  FFF10FB2  5B18              movu.b  r1, r8
  FFF10FB4  EF27              mov.l   r2, r7
  FFF10FB6  05C5AE01          bsr.a   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF10FBA  6111              cmp     #1, r1
  FFF10FBC  FCDB50            sceq.l  r5
  FFF10FBF  EF81              mov.l   r8, r1
  FFF10FC1  5B77              movu.b  r7, r7
  FFF10FC3  EF56              mov.l   r5, r6
  FFF10FC5  397EFF            bsr.w   sub_FFF10F43  ; XREF OUT: 0xFFF10F43:sub_FFF10F43
  FFF10FC8  6107              cmp     #0, r7
  FFF10FCA  211C              bne.b   loc_FFF10FE6  ; XREF OUT: 0xFFF10FE6:loc_FFF10FE6
  FFF10FCC  FB3210040000      mov.l   #byte_410, r3  ; XREF OUT: 0x00000410:byte_410
  FFF10FD2  F13D05            bclr    #5, 5[r3].b
  FFF10FD5  F13F05            bclr    #7, 5[r3].b
  FFF10FD8  6605              mov.l   #0, r5
  FFF10FDA  903D              mov.w   r5, 2[r3]
  FFF10FDC  A0B5              mov.l   r5, 8[r3]
  FFF10FDE  F13605            bset    #6, 5[r3].b
  FFF10FE1  E73903            mov.l   r9, 0Ch[r3]
  FFF10FE4  2E36              bra.b   loc_FFF1101A  ; XREF OUT: 0xFFF1101A:loc_FFF1101A
loc_FFF10FE6:
  ; XREF IN: 0xFFF10FCA(Code_Near_Jump)
  FFF10FE6  6106              cmp     #0, r6
  FFF10FE8  FCDB31            scne.l  r3
  FFF10FEB  6C48              shll    #4, r8
  FFF10FED  6C13              shll    #1, r3
  FFF10FEF  4B38              add     r3, r8
  FFF10FF1  FB3210040000      mov.l   #byte_410, r3  ; XREF OUT: 0x00000410:byte_410
  FFF10FF7  F13D05            bclr    #5, 5[r3].b
  FFF10FFA  F13F05            bclr    #7, 5[r3].b
  FFF10FFD  FB52DEDEF7FF      mov.l   #unk_FFF7DEDE, r5  ; XREF OUT: 0xFFF7DEDE:unk_FFF7DEDE
  FFF11003  4B85              add     r8, r5
  FFF11005  D45301            mov.w   [r5], 2[r3]
  FFF11008  F13605            bset    #6, 5[r3].b
  FFF1100B  FB5204370000      mov.l   #byte_3704, r5  ; XREF OUT: 0x00003704:byte_3704
  FFF11011  3E3200            mov.l   #0, 8[r3]
  FFF11014  E73903            mov.l   r9, 0Ch[r3]
  FFF11017  F85500            mov.w   #0, [r5]
loc_FFF1101A:
  ; XREF IN: 0xFFF10FE4(Code_Near_Jump)
  FFF1101A  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF11020  F054              bset    #4, [r5].b
  FFF11022  3F6904            rtsd    #10h, r6-r9
