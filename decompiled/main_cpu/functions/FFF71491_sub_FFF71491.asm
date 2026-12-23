; ============================================================================
; Function: sub_FFF71491
; Address:  0xFFF71491 - 0xFFF714F7 (size=102 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF71990 (sub_FFF718BC) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF704D3 (sub_FFF704D3) [Code_Near_Call]
;   -> 0xFFF7057E (sub_FFF7057E) [Code_Near_Call]
;   -> 0xFFF715D5 (sub_FFF715D5) [Code_Near_Call]
;   -> 0xFFF71164 (sub_FFF71164) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF71491:
  ; XREF IN: 0xFFF71990(Code_Near_Call)
  FFF71491  7EA6              push.l  r6
  FFF71493  6040              sub     #4, sp
  FFF71495  6611              mov.l   #1, r1
  FFF71497  053CF0FF          bsr.a   sub_FFF704D3  ; XREF OUT: 0xFFF704D3:sub_FFF704D3
  FFF7149B  711600            add     #0, r1, r6
  FFF7149E  294A              blt.b   loc_FFF714E8  ; XREF OUT: 0xFFF714E8:loc_FFF714E8
  FFF714A0  754680            mov.l   #-80h, r6
loc_FFF714A3:
  ; XREF IN: 0xFFF714D6(Code_Near_Jump)
  FFF714A3  F809FFFD          mov.w   #-201h, 4+var_4[sp]
  FFF714A7  6621              mov.l   #2, r1
  FFF714A9  EF02              mov.l   sp, r2
  FFF714AB  05D3F0FF          bsr.a   sub_FFF7057E  ; XREF OUT: 0xFFF7057E:sub_FFF7057E
  FFF714AF  6101              cmp     #0, r1
  FFF714B1  2920              blt.b   loc_FFF714D1  ; XREF OUT: 0xFFF714D1:loc_FFF714D1
  FFF714B3  392201            bsr.w   sub_FFF715D5  ; XREF OUT: 0xFFF715D5:sub_FFF715D5
  FFF714B6  6101              cmp     #0, r1
  FFF714B8  2919              blt.b   loc_FFF714D1  ; XREF OUT: 0xFFF714D1:loc_FFF714D1
  FFF714BA  39AAFC            bsr.w   sub_FFF71164  ; XREF OUT: 0xFFF71164:sub_FFF71164
  FFF714BD  6101              cmp     #0, r1
  FFF714BF  2912              blt.b   loc_FFF714D1  ; XREF OUT: 0xFFF714D1:loc_FFF714D1
  FFF714C1  FB5E408208        mov.l   #SCI0_BASE, r5  ; XREF OUT: 0x00088240:SCI0_BASE
  FFF714C6  3C5200            mov.b   #0, 2[r5]
  FFF714C9  F85480            mov.b   #-80h, [r5]
  FFF714CC  6601              mov.l   #0, r1
  FFF714CE  3F6602            rtsd    #8, r6-r6
loc_FFF714D1:
  ; XREF IN: 0xFFF714B1(Code_Near_Jump), 0xFFF714B8(Code_Near_Jump), 0xFFF714BF(Code_Near_Jump)
  FFF714D1  3993FC            bsr.w   sub_FFF71164  ; XREF OUT: 0xFFF71164:sub_FFF71164
  FFF714D4  6016              sub     #1, r6
  FFF714D6  21CD              bne.b   loc_FFF714A3  ; XREF OUT: 0xFFF714A3:loc_FFF714A3
  FFF714D8  FB12000044C0      mov.l   #-3FBC0000h, r1
  FFF714DE  0567EDFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF714E2  FB16FE            mov.l   #-2, r1
  FFF714E5  3F6602            rtsd    #8, r6-r6
loc_FFF714E8:
  ; XREF IN: 0xFFF7149E(Code_Near_Jump)
  FFF714E8  FB1200D643C0      mov.l   #-3FBC2A00h, r1
  FFF714EE  0557EDFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF714F2  EF61              mov.l   r6, r1
  FFF714F4  3F6602            rtsd    #8, r6-r6
