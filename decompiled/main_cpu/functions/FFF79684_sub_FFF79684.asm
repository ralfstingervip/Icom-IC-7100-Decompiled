; ============================================================================
; Function: sub_FFF79684
; Address:  0xFFF79684 - 0xFFF796BD (size=57 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF79B36 (sub_FFF79B1D) [Code_Near_Call]
;   <- 0xFFF7A120 (sub_FFF79FC9) [Code_Near_Call]
;   <- 0xFFF7A693 (sub_FFF7A680) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF78068 (sub_FFF78068) [Code_Near_Call]
;   -> 0xFFF77FA9 (sub_FFF77FA9) [Code_Near_Call]
;   -> 0xFFF794EF (sub_FFF794EF) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF79684:
  ; XREF IN: 0xFFF79B36(Code_Near_Call), 0xFFF7A120(Code_Near_Call), 0xFFF7A693(Code_Near_Call)
  FFF79684  6E68              pushm   r6-r8
  FFF79686  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF7968C  EC47              mov.l   [r4], r7
  FFF7968E  EF16              mov.l   r1, r6
  FFF79690  EC71              mov.l   [r7], r1
  FFF79692  EF28              mov.l   r2, r8
  FFF79694  05A10E00          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF79698  6601              mov.l   #0, r1
  FFF7969A  39CEE9            bsr.w   sub_FFF78068  ; XREF OUT: 0xFFF78068:sub_FFF78068
  FFF7969D  A8F9              mov.l   0Ch[r7], r1
  FFF7969F  EF62              mov.l   r6, r2
  FFF796A1  3908E9            bsr.w   sub_FFF77FA9  ; XREF OUT: 0xFFF77FA9:sub_FFF77FA9
  FFF796A4  FB6AFAB9          mov.l   #-4606h, r6
  FFF796A8  6101              cmp     #0, r1
  FFF796AA  10                beq.s   loc_FFF796B2  ; XREF OUT: 0xFFF796B2:loc_FFF796B2
  FFF796AB  EF82              mov.l   r8, r2
  FFF796AD  3942FE            bsr.w   sub_FFF794EF  ; XREF OUT: 0xFFF794EF:sub_FFF794EF
  FFF796B0  EF16              mov.l   r1, r6
loc_FFF796B2:
  ; XREF IN: 0xFFF796AA(Code_Near_Jump)
  FFF796B2  EC71              mov.l   [r7], r1
  FFF796B4  05970E00          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF796B8  EF61              mov.l   r6, r1
  FFF796BA  3F6803            rtsd    #0Ch, r6-r8
