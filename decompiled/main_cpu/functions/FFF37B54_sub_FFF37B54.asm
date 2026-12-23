; ============================================================================
; Function: sub_FFF37B54
; Address:  0xFFF37B54 - 0xFFF37B63 (size=123 bytes, chunks=2)
; Callees (3):
;   -> 0xFFF53198 (sub_FFF53198) [Code_Near_Call]
;   -> 0xFFF53106 (sub_FFF53106) [Code_Near_Call]
;   -> 0xFFF4D508 (sub_FFF4D508) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF37B54..0xFFF37B63 ---
sub_FFF37B54:
  ; XREF IN: 0xFFF7FFF8(Data_Offset)
  FFF37B54  FB4255B6F9FF      mov.l   #unk_FFF9B655, r4  ; XREF OUT: 0xFFF9B655:unk_FFF9B655
  FFF37B5A  5B15              movu.b  r1, r5
  FFF37B5C  FEC541            movu.b  [r5, r4], r1
  FFF37B5F  043BB501          bra.a   loc_FFF5309A  ; XREF OUT: 0xFFF5309A:loc_FFF5309A
; --- Chunk 0xFFF5309A..0xFFF53106 ---
loc_FFF5309A:
  ; XREF IN: 0xFFF37B5F(Code_Near_Jump)
  FFF5309A  6E67              pushm   r6-r7
  FFF5309C  7100F0            add     #-10h, sp, sp
  FFF5309F  EF16              mov.l   r1, r6
  FFF530A1  39F700            bsr.w   sub_FFF53198  ; XREF OUT: 0xFFF53198:sub_FFF53198
  FFF530A4  5B65              movu.b  r6, r5
  FFF530A6  6607              mov.l   #0, r7
  FFF530A8  75552B            cmp     #2Bh, r5 ; '+'
  FFF530AB  18                bne.s   loc_FFF530B3  ; XREF OUT: 0xFFF530B3:loc_FFF530B3
  FFF530AC  395A00            bsr.w   sub_FFF53106  ; XREF OUT: 0xFFF53106:sub_FFF53106
  FFF530AF  EF17              mov.l   r1, r7
  FFF530B1  2E50              bra.b   loc_FFF53101  ; XREF OUT: 0xFFF53101:loc_FFF53101
loc_FFF530B3:
  ; XREF IN: 0xFFF530AB(Code_Near_Jump)
  FFF530B3  755552            cmp     #52h, r5 ; 'R'
  FFF530B6  211D              bne.b   loc_FFF530D3  ; XREF OUT: 0xFFF530D3:loc_FFF530D3
  FFF530B8  6101              cmp     #0, r1
  FFF530BA  2045              beq.b   loc_FFF530FF  ; XREF OUT: 0xFFF530FF:loc_FFF530FF
  FFF530BC  FB52E7EB0000      mov.l   #byte_EBE7, r5  ; XREF OUT: 0x0000EBE7:byte_EBE7
  FFF530C2  5852              movu.b  [r5], r2
  FFF530C4  EF01              mov.l   sp, r1
  FFF530C6  0542A4FF          bsr.a   sub_FFF4D508  ; XREF OUT: 0xFFF4D508:sub_FFF4D508
  FFF530CA  5805              movu.b  18h+var_18[sp], r5
  FFF530CC  75552F            cmp     #2Fh, r5 ; '/'
  FFF530CF  2030              beq.b   loc_FFF530FF  ; XREF OUT: 0xFFF530FF:loc_FFF530FF
  FFF530D1  2E30              bra.b   loc_FFF53101  ; XREF OUT: 0xFFF53101:loc_FFF53101
loc_FFF530D3:
  ; XREF IN: 0xFFF530B6(Code_Near_Jump)
  FFF530D3  755553            cmp     #53h, r5 ; 'S'
  FFF530D6  211E              bne.b   loc_FFF530F4  ; XREF OUT: 0xFFF530F4:loc_FFF530F4
  FFF530D8  6101              cmp     #0, r1
  FFF530DA  2025              beq.b   loc_FFF530FF  ; XREF OUT: 0xFFF530FF:loc_FFF530FF
  FFF530DC  FB52E7EB0000      mov.l   #byte_EBE7, r5  ; XREF OUT: 0x0000EBE7:byte_EBE7
  FFF530E2  5852              movu.b  [r5], r2
  FFF530E4  710108            add     #18h+var_10, sp, r1
  FFF530E7  0521A4FF          bsr.a   sub_FFF4D508  ; XREF OUT: 0xFFF4D508:sub_FFF4D508
  FFF530EB  B205              movu.b  18h+var_10[sp], r5
  FFF530ED  75552F            cmp     #2Fh, r5 ; '/'
  FFF530F0  210F              bne.b   loc_FFF530FF  ; XREF OUT: 0xFFF530FF:loc_FFF530FF
  FFF530F2  2E0F              bra.b   loc_FFF53101  ; XREF OUT: 0xFFF53101:loc_FFF53101
loc_FFF530F4:
  ; XREF IN: 0xFFF530D6(Code_Near_Jump)
  FFF530F4  755554            cmp     #54h, r5 ; 'T'
  FFF530F7  15                beq.s   loc_FFF530FC  ; XREF OUT: 0xFFF530FC:loc_FFF530FC
  FFF530F8  755555            cmp     #55h, r5 ; 'U'
  FFF530FB  1C                bne.s   loc_FFF530FF  ; XREF OUT: 0xFFF530FF:loc_FFF530FF
loc_FFF530FC:
  ; XREF IN: 0xFFF530F7(Code_Near_Jump)
  FFF530FC  6607              mov.l   #0, r7
  FFF530FE  0B                bra.s   loc_FFF53101  ; XREF OUT: 0xFFF53101:loc_FFF53101
loc_FFF530FF:
  ; XREF IN: 0xFFF530BA(Code_Near_Jump), 0xFFF530CF(Code_Near_Jump), 0xFFF530DA(Code_Near_Jump), 0xFFF530F0(Code_Near_Jump), 0xFFF530FB(Code_Near_Jump)
  FFF530FF  6617              mov.l   #1, r7
loc_FFF53101:
  ; XREF IN: 0xFFF530B1(Code_Near_Jump), 0xFFF530D1(Code_Near_Jump), 0xFFF530F2(Code_Near_Jump), 0xFFF530FE(Code_Near_Jump)
  FFF53101  EF71              mov.l   r7, r1
  FFF53103  3F6706            rtsd    #18h, r6-r7
