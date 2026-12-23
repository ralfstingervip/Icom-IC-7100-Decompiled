; ============================================================================
; Function: sub_FFF10061
; Address:  0xFFF10061 - 0xFFF100DD (size=124 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F6B1 (sub_FFF0F487) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF0FE8B (sub_FFF0FE8B) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Jump]
; ============================================================================

sub_FFF10061:
  ; XREF IN: 0xFFF0F6B1(Code_Near_Call)
  FFF10061  66E1              mov.l   #0Eh, r1
  FFF10063  39530D            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF10066  39530D            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF10069  39850D            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF1006C  6101              cmp     #0, r1
  FFF1006E  206E              beq.b   loc_FFF100DC  ; XREF OUT: 0xFFF100DC:loc_FFF100DC
  FFF10070  05C51C00          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF10074  6101              cmp     #0, r1
  FFF10076  2162              bne.b   loc_FFF100D8  ; XREF OUT: 0xFFF100D8:loc_FFF100D8
  FFF10078  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1007E  B251              movu.b  8[r5], r1
  FFF10080  64F1              and     #0Fh, r1
  FFF10082  05F7E3FF          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF10086  6141              cmp     #4, r1
  FFF10088  204D              beq.b   loc_FFF100D5  ; XREF OUT: 0xFFF100D5:loc_FFF100D5
  FFF1008A  6161              cmp     #6, r1
  FFF1008C  2049              beq.b   loc_FFF100D5  ; XREF OUT: 0xFFF100D5:loc_FFF100D5
  FFF1008E  6151              cmp     #5, r1
  FFF10090  2045              beq.b   loc_FFF100D5  ; XREF OUT: 0xFFF100D5:loc_FFF100D5
  FFF10092  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10098  F457              btst    #7, [r5].b
  FFF1009A  FCDB52            scgeu.l r5
  FFF1009D  6040              sub     #4, sp
  FFF1009F  C305              mov.b   r5, 4+var_4[sp]
  FFF100A1  EF15              mov.l   r1, r5
  FFF100A3  6335              mul     #3, r5
  FFF100A5  FB32FFD50000      mov.l   #byte_D5FF, r3  ; XREF OUT: 0x0000D5FF:byte_D5FF
  FFF100AB  4835              add     [r3], r5
  FFF100AD  FB127EC10000      mov.l   #byte_C17E, r1  ; XREF OUT: 0x0000C17E:byte_C17E
  FFF100B3  4B51              add     r5, r1
  FFF100B5  FB52598D0000      mov.l   #byte_8D59, r5  ; XREF OUT: 0x00008D59:byte_8D59
  FFF100BB  5854              movu.b  [r5], r4
  FFF100BD  66D3              mov.l   #0Dh, r3
  FFF100BF  6602              mov.l   #0, r2
  FFF100C1  39CAFD            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF100C4  6240              add     #4, sp
  FFF100C6  6101              cmp     #0, r1
  FFF100C8  200D              beq.b   loc_FFF100D5  ; XREF OUT: 0xFFF100D5:loc_FFF100D5
  FFF100CA  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF100D0  F056              bset    #6, [r5].b
  FFF100D2  F054              bset    #4, [r5].b
  FFF100D4  08                bra.s   loc_FFF100DC  ; XREF OUT: 0xFFF100DC:loc_FFF100DC
loc_FFF100D5:
  ; XREF IN: 0xFFF10088(Code_Near_Jump), 0xFFF1008C(Code_Near_Jump), 0xFFF10090(Code_Near_Jump), 0xFFF100C8(Code_Near_Jump)
  FFF100D5  3810F3            bra.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF100D8:
  ; XREF IN: 0xFFF10076(Code_Near_Jump)
  FFF100D8  04631900          bra.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
loc_FFF100DC:
  ; XREF IN: 0xFFF1006E(Code_Near_Jump), 0xFFF100D4(Code_Near_Jump)
  FFF100DC  02                rts
