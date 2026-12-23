; ============================================================================
; Function: sub_FFF31981
; Address:  0xFFF31981 - 0xFFF31A43 (size=194 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF31967 (sub_FFF31967) [Code_Near_Call]
;   <- 0xFFF3197B (sub_FFF3197B) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF2F9C5 (sub_FFF2F9C5) [Code_Near_Call]
;   -> 0xFFF2FA3C (sub_FFF2FA3C) [Code_Near_Call]
;   -> 0xFFF2BE7B (sub_FFF2BE7B) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EACE: '(No Group)'
; ============================================================================

sub_FFF31981:
  ; XREF IN: 0xFFF31967(Code_Near_Call), 0xFFF3197B(Code_Near_Call)
  FFF31981  7EA6              push.l  r6
  FFF31983  FB1204090000      mov.l   #byte_904, r1  ; XREF OUT: 0x00000904:byte_904
  FFF31989  754310            mov.l   #10h, r3
  FFF3198C  754220            mov.l   #20h, r2 ; ' '
  FFF3198F  7F88              sstr.b
  FFF31991  FB1204090000      mov.l   #byte_904, r1  ; XREF OUT: 0x00000904:byte_904
  FFF31997  FB22F9F10000      mov.l   #byte_F1F9, r2  ; XREF OUT: 0x0000F1F9:byte_F1F9
  FFF3199D  754310            mov.l   #10h, r3
  FFF319A0  7F8F              smovf
  FFF319A2  FB424DC30000      mov.l   #byte_C34D, r4  ; XREF OUT: 0x0000C34D:byte_C34D
  FFF319A8  FB52A5090000      mov.l   #byte_9A5, r5  ; XREF OUT: 0x000009A5:byte_9A5
  FFF319AE  5843              movu.b  [r4], r3
  FFF319B0  F9542104          mov.b   #4, 21h[r5]
  FFF319B4  FB22EBF10000      mov.l   #byte_F1EB, r2  ; XREF OUT: 0x0000F1EB:byte_F1EB
  FFF319BA  715122            add     #22h, r5, r1 ; '"'
  FFF319BD  3908E0            bsr.w   sub_FFF2F9C5  ; XREF OUT: 0xFFF2F9C5:sub_FFF2F9C5
  FFF319C0  FB424DC30000      mov.l   #byte_C34D, r4  ; XREF OUT: 0x0000C34D:byte_C34D
  FFF319C6  5843              movu.b  [r4], r3
  FFF319C8  FB22EFF10000      mov.l   #byte_F1EF, r2  ; XREF OUT: 0x0000F1EF:byte_F1EF
  FFF319CE  FB12A5090000      mov.l   #byte_9A5, r1  ; XREF OUT: 0x000009A5:byte_9A5
  FFF319D4  FB62E2090000      mov.l   #byte_9E2, r6  ; XREF OUT: 0x000009E2:byte_9E2
  FFF319DA  3962E0            bsr.w   sub_FFF2FA3C  ; XREF OUT: 0xFFF2FA3C:sub_FFF2FA3C
  FFF319DD  EF61              mov.l   r6, r1
  FFF319DF  754313            mov.l   #13h, r3
  FFF319E2  754220            mov.l   #20h, r2 ; ' '
  FFF319E5  7F88              sstr.b
  FFF319E7  FB52EBF10000      mov.l   #byte_F1EB, r5  ; XREF OUT: 0x0000F1EB:byte_F1EB
  FFF319ED  B7D4              movu.b  1Eh[r5], r4
  FFF319EF  6104              cmp     #0, r4
  FFF319F1  2117              bne.b   loc_FFF31A08  ; XREF OUT: 0xFFF31A08:loc_FFF31A08
  FFF319F3  3988A4            bsr.w   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF319F6  FB22D9EAF9FF      mov.l   #unk_FFF9EAD9, r2  ; XREF OUT: 0xFFF9EAD9:unk_FFF9EAD9
  FFF319FC  6101              cmp     #0, r1
  FFF319FE  2132              bne.b   loc_FFF31A30  ; XREF OUT: 0xFFF31A30:loc_FFF31A30
  FFF31A00  FB22CEEAF9FF      mov.l   #aNoGroup, r2; "(No Group)"  ; XREF OUT: 0xFFF9EACE:aNoGroup
  FFF31A06  2E2A              bra.b   loc_FFF31A30  ; XREF OUT: 0xFFF31A30:loc_FFF31A30
loc_FFF31A08:
  ; XREF IN: 0xFFF319F1(Code_Near_Jump)
  FFF31A08  FB32FC080000      mov.l   #byte_8FC, r3  ; XREF OUT: 0x000008FC:byte_8FC
  FFF31A0E  714540            add     #40h, r4, r5 ; '@'
  FFF31A11  FB42E0090000      mov.l   #byte_9E0, r4  ; XREF OUT: 0x000009E0:byte_9E0
  FFF31A17  F934E304          mov.b   #4, 0E3h[r3]
  FFF31A1B  C345              mov.b   r5, [r4]
  FFF31A1D  3C4120            mov.b   #20h, 1[r4] ; ' '
  FFF31A20  EF61              mov.l   r6, r1
  FFF31A22  FB220AF20000      mov.l   #byte_F20A, r2  ; XREF OUT: 0x0000F20A:byte_F20A
  FFF31A28  754310            mov.l   #10h, r3
  FFF31A2B  7F8F              smovf
  FFF31A2D  3F6601            rtsd    #4, r6-r6
loc_FFF31A30:
  ; XREF IN: 0xFFF319FE(Code_Near_Jump), 0xFFF31A06(Code_Near_Jump)
  FFF31A30  FB32FC080000      mov.l   #byte_8FC, r3  ; XREF OUT: 0x000008FC:byte_8FC
  FFF31A36  F934E305          mov.b   #5, 0E3h[r3]
  FFF31A3A  EF61              mov.l   r6, r1
  FFF31A3C  05CB90FE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF31A40  3F6601            rtsd    #4, r6-r6
