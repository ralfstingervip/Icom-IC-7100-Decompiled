; ============================================================================
; Function: sub_FFF4F3B3
; Address:  0xFFF4F3B3 - 0xFFF4F435 (size=130 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF504FE (sub_FFF504F8) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF4DCCF (sub_FFF4DCCF) [Code_Near_Call]
;   -> 0xFFF54F43 (sub_FFF54F43) [Code_Near_Call]
;   -> 0xFFF4FF40 (sub_FFF4FF40) [Code_Near_Call]
;   -> 0xFFF50505 (sub_FFF50505) [Code_Near_Call]
; ============================================================================

sub_FFF4F3B3:
  ; XREF IN: 0xFFF504FE(Code_Near_Call)
  FFF4F3B3  7100F0            add     #-10h, sp, sp
  FFF4F3B6  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF4F3BC  5845              movu.b  [r4], r5
  FFF4F3BE  6115              cmp     #1, r5
  FFF4F3C0  216A              bne.b   loc_FFF4F42A  ; XREF OUT: 0xFFF4F42A:loc_FFF4F42A
  FFF4F3C2  050DE9FF          bsr.a   sub_FFF4DCCF  ; XREF OUT: 0xFFF4DCCF:sub_FFF4DCCF
  FFF4F3C6  6101              cmp     #0, r1
  FFF4F3C8  2062              beq.b   loc_FFF4F42A  ; XREF OUT: 0xFFF4F42A:loc_FFF4F42A
  FFF4F3CA  05795B00          bsr.a   sub_FFF54F43  ; XREF OUT: 0xFFF54F43:sub_FFF54F43
  FFF4F3CE  6101              cmp     #0, r1
  FFF4F3D0  215A              bne.b   loc_FFF4F42A  ; XREF OUT: 0xFFF4F42A:loc_FFF4F42A
  FFF4F3D2  6621              mov.l   #2, r1
  FFF4F3D4  056C0B00          bsr.a   sub_FFF4FF40  ; XREF OUT: 0xFFF4FF40:sub_FFF4FF40
  FFF4F3D8  6101              cmp     #0, r1
  FFF4F3DA  2050              beq.b   loc_FFF4F42A  ; XREF OUT: 0xFFF4F42A:loc_FFF4F42A
  FFF4F3DC  FBF22A3E0000      mov.l   #byte_3E2A, r15  ; XREF OUT: 0x00003E2A:byte_3E2A
  FFF4F3E2  5CF3              movu.w  [r15], r3
  FFF4F3E4  5DF401            movu.w  2[r15], r4
  FFF4F3E7  4743              cmp     r4, r3
  FFF4F3E9  204A              beq.b   loc_FFF4F433  ; XREF OUT: 0xFFF4F433:loc_FFF4F433
  FFF4F3EB  6602              mov.l   #0, r2
  FFF4F3ED  FB122A3B0000      mov.l   #byte_3B2A, r1  ; XREF OUT: 0x00003B2A:byte_3B2A
loc_FFF4F3F3:
  ; XREF IN: 0xFFF4F40D(Code_Near_Jump), 0xFFF4F411(Code_Near_Jump)
  FFF4F3F3  FEC415            movu.b  [r4, r1], r5
  FFF4F3F6  5B22              movu.b  r2, r2
  FFF4F3F8  FE0205            mov.b   r5, [r2, sp]
  FFF4F3FB  4734              cmp     r3, r4
  FFF4F3FD  2016              beq.b   loc_FFF4F413  ; XREF OUT: 0xFFF4F413:loc_FFF4F413
  FFF4F3FF  61F2              cmp     #0Fh, r2
  FFF4F401  2212              bgeu.b  loc_FFF4F413  ; XREF OUT: 0xFFF4F413:loc_FFF4F413
  FFF4F403  6214              add     #1, r4
  FFF4F405  5F44              movu.w  r4, r4
  FFF4F407  6212              add     #1, r2
  FFF4F409  7604FF02          cmp     #2FFh, r4
  FFF4F40D  25E6              bleu.b  loc_FFF4F3F3  ; XREF OUT: 0xFFF4F3F3:loc_FFF4F3F3
  FFF4F40F  6604              mov.l   #0, r4
  FFF4F411  2EE2              bra.b   loc_FFF4F3F3  ; XREF OUT: 0xFFF4F3F3:loc_FFF4F3F3
loc_FFF4F413:
  ; XREF IN: 0xFFF4F3FD(Code_Near_Jump), 0xFFF4F401(Code_Near_Jump)
  FFF4F413  FB32B80D0000      mov.l   #byte_DB8, r3  ; XREF OUT: 0x00000DB8:byte_DB8
  FFF4F419  EC35              mov.l   [r3], r5
  FFF4F41B  6105              cmp     #0, r5
  FFF4F41D  2116              bne.b   loc_FFF4F433  ; XREF OUT: 0xFFF4F433:loc_FFF4F433
  FFF4F41F  D7F401            mov.w   r4, 2[r15]
  FFF4F422  EF01              mov.l   sp, r1
  FFF4F424  05E11000          bsr.a   sub_FFF50505  ; XREF OUT: 0xFFF50505:sub_FFF50505
  FFF4F428  6704              rtsd    #4
loc_FFF4F42A:
  ; XREF IN: 0xFFF4F3C0(Code_Near_Jump), 0xFFF4F3C8(Code_Near_Jump), 0xFFF4F3D0(Code_Near_Jump), 0xFFF4F3DA(Code_Near_Jump)
  FFF4F42A  FBF22A3E0000      mov.l   #byte_3E2A, r15  ; XREF OUT: 0x00003E2A:byte_3E2A
  FFF4F430  D4FF01            mov.w   [r15], 2[r15]
loc_FFF4F433:
  ; XREF IN: 0xFFF4F3E9(Code_Near_Jump), 0xFFF4F41D(Code_Near_Jump)
  FFF4F433  6704              rtsd    #4
