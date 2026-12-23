; ============================================================================
; Function: sub_FFF4F617
; Address:  0xFFF4F617 - 0xFFF4F71E (size=263 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BFB2 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF4F869 (sub_FFF4F869) [Code_Near_Call]
;   -> 0xFFF4F883 (sub_FFF4F883) [Code_Near_Call]
;   -> 0xFFF4F89D (sub_FFF4F89D) [Code_Near_Call]
;   -> 0xFFF4F8EB (sub_FFF4F8EB) [Code_Near_Call]
;   -> 0xFFF4F916 (sub_FFF4F916) [Code_Near_Jump]
; ============================================================================

sub_FFF4F617:
  ; XREF IN: 0xFFF1BFB2(Code_Near_Call)
  FFF4F617  FB42303E0000      mov.l   #byte_3E30, r4  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4F61D  F84500            mov.w   #0, [r4]
  FFF4F620  6603              mov.l   #0, r3
  FFF4F622  FB42343E0000      mov.l   #byte_3E34, r4  ; XREF OUT: 0x00003E34:byte_3E34
  FFF4F628  D343              mov.w   r3, [r4]
  FFF4F62A  FB42383E0000      mov.l   #byte_3E38, r4  ; XREF OUT: 0x00003E38:byte_3E38
  FFF4F630  FB52323E0000      mov.l   #byte_3E32, r5  ; XREF OUT: 0x00003E32:byte_3E32
  FFF4F636  D343              mov.w   r3, [r4]
  FFF4F638  FB423C3E0000      mov.l   #byte_3E3C, r4  ; XREF OUT: 0x00003E3C:byte_3E3C
  FFF4F63E  C353              mov.b   r3, [r5]
  FFF4F640  FB52363E0000      mov.l   #byte_3E36, r5  ; XREF OUT: 0x00003E36:byte_3E36
  FFF4F646  C343              mov.b   r3, [r4]
  FFF4F648  FB42403E0000      mov.l   #byte_3E40, r4  ; XREF OUT: 0x00003E40:byte_3E40
  FFF4F64E  C353              mov.b   r3, [r5]
  FFF4F650  FB523A3E0000      mov.l   #byte_3E3A, r5  ; XREF OUT: 0x00003E3A:byte_3E3A
  FFF4F656  C343              mov.b   r3, [r4]
  FFF4F658  FB42443E0000      mov.l   #byte_3E44, r4  ; XREF OUT: 0x00003E44:byte_3E44
  FFF4F65E  C353              mov.b   r3, [r5]
  FFF4F660  C343              mov.b   r3, [r4]
  FFF4F662  6624              mov.l   #2, r4
  FFF4F664  FB52483E0000      mov.l   #byte_3E48, r5  ; XREF OUT: 0x00003E48:byte_3E48
loc_FFF4F66A:
  ; XREF IN: 0xFFF4F671(Code_Near_Jump)
  FFF4F66A  F85400            mov.b   #0, [r5]
  FFF4F66D  6245              add     #4, r5
  FFF4F66F  6014              sub     #1, r4
  FFF4F671  21F9              bne.b   loc_FFF4F66A  ; XREF OUT: 0xFFF4F66A:loc_FFF4F66A
  FFF4F673  754434            mov.l   #34h, r4 ; '4'
  FFF4F676  FB52543E0000      mov.l   #byte_3E54, r5  ; XREF OUT: 0x00003E54:byte_3E54
loc_FFF4F67C:
  ; XREF IN: 0xFFF4F682(Code_Near_Jump)
  FFF4F67C  C353              mov.b   r3, [r5]
  FFF4F67E  6245              add     #4, r5
  FFF4F680  6014              sub     #1, r4
  FFF4F682  21FA              bne.b   loc_FFF4F67C  ; XREF OUT: 0xFFF4F67C:loc_FFF4F67C
  FFF4F684  6605              mov.l   #0, r5
  FFF4F686  FB42503E0000      mov.l   #byte_3E50, r4  ; XREF OUT: 0x00003E50:byte_3E50
  FFF4F68C  C345              mov.b   r5, [r4]
  FFF4F68E  FB42243F0000      mov.l   #byte_3F24, r4  ; XREF OUT: 0x00003F24:byte_3F24
  FFF4F694  C345              mov.b   r5, [r4]
  FFF4F696  FB42283F0000      mov.l   #byte_3F28, r4  ; XREF OUT: 0x00003F28:byte_3F28
  FFF4F69C  C345              mov.b   r5, [r4]
  FFF4F69E  FB422C3F0000      mov.l   #byte_3F2C, r4  ; XREF OUT: 0x00003F2C:byte_3F2C
  FFF4F6A4  C345              mov.b   r5, [r4]
  FFF4F6A6  FB42303F0000      mov.l   #byte_3F30, r4  ; XREF OUT: 0x00003F30:byte_3F30
  FFF4F6AC  C345              mov.b   r5, [r4]
  FFF4F6AE  FB52383F0000      mov.l   #byte_3F38, r5  ; XREF OUT: 0x00003F38:byte_3F38
  FFF4F6B4  C353              mov.b   r3, [r5]
  FFF4F6B6  FB52343F0000      mov.l   #byte_3F34, r5  ; XREF OUT: 0x00003F34:byte_3F34
  FFF4F6BC  C353              mov.b   r3, [r5]
  FFF4F6BE  FB523C3F0000      mov.l   #byte_3F3C, r5  ; XREF OUT: 0x00003F3C:byte_3F3C
  FFF4F6C4  C353              mov.b   r3, [r5]
  FFF4F6C6  FB52403F0000      mov.l   #byte_3F40, r5  ; XREF OUT: 0x00003F40:byte_3F40
  FFF4F6CC  C353              mov.b   r3, [r5]
  FFF4F6CE  FB52443F0000      mov.l   #byte_3F44, r5  ; XREF OUT: 0x00003F44:byte_3F44
  FFF4F6D4  C353              mov.b   r3, [r5]
  FFF4F6D6  FB52483F0000      mov.l   #byte_3F48, r5  ; XREF OUT: 0x00003F48:byte_3F48
  FFF4F6DC  C353              mov.b   r3, [r5]
  FFF4F6DE  66A4              mov.l   #0Ah, r4
  FFF4F6E0  FB524C3F0000      mov.l   #byte_3F4C, r5  ; XREF OUT: 0x00003F4C:byte_3F4C
loc_FFF4F6E6:
  ; XREF IN: 0xFFF4F6ED(Code_Near_Jump)
  FFF4F6E6  F85400            mov.b   #0, [r5]
  FFF4F6E9  6245              add     #4, r5
  FFF4F6EB  6014              sub     #1, r4
  FFF4F6ED  21F9              bne.b   loc_FFF4F6E6  ; XREF OUT: 0xFFF4F6E6:loc_FFF4F6E6
  FFF4F6EF  754414            mov.l   #14h, r4
  FFF4F6F2  FB52743F0000      mov.l   #byte_3F74, r5  ; XREF OUT: 0x00003F74:byte_3F74
loc_FFF4F6F8:
  ; XREF IN: 0xFFF4F6FF(Code_Near_Jump)
  FFF4F6F8  F85400            mov.b   #0, [r5]
  FFF4F6FB  6245              add     #4, r5
  FFF4F6FD  6014              sub     #1, r4
  FFF4F6FF  21F9              bne.b   loc_FFF4F6F8  ; XREF OUT: 0xFFF4F6F8:loc_FFF4F6F8
  FFF4F701  FB12F9E80000      mov.l   #byte_E8F9, r1  ; XREF OUT: 0x0000E8F9:byte_E8F9
  FFF4F707  754315            mov.l   #15h, r3
  FFF4F70A  754220            mov.l   #20h, r2 ; ' '
  FFF4F70D  7F88              sstr.b
  FFF4F70F  395A01            bsr.w   sub_FFF4F869  ; XREF OUT: 0xFFF4F869:sub_FFF4F869
  FFF4F712  397101            bsr.w   sub_FFF4F883  ; XREF OUT: 0xFFF4F883:sub_FFF4F883
  FFF4F715  398801            bsr.w   sub_FFF4F89D  ; XREF OUT: 0xFFF4F89D:sub_FFF4F89D
  FFF4F718  39D301            bsr.w   sub_FFF4F8EB  ; XREF OUT: 0xFFF4F8EB:sub_FFF4F8EB
  FFF4F71B  38FB01            bra.w   sub_FFF4F916  ; XREF OUT: 0xFFF4F916:sub_FFF4F916
