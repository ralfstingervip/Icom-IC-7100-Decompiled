; ============================================================================
; Function: sub_FFF10000
; Address:  0xFFF10000 - 0xFFF10061 (size=97 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0FFF4 (sub_FFF0FFDE) [Code_Near_Jump]
;   <- 0xFFF0FFFC (sub_FFF0FFDE) [Code_Near_Jump]
; Callees (8):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Jump]
;   -> 0xFFF214F3 (sub_FFF214F3) [Code_Near_Call]
;   -> 0xFFF0FE8B (sub_FFF0FE8B) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF10000:
  ; XREF IN: 0xFFF8CD1C(Data_Offset)
  FFF10000  39B60D            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF10003  39B60D            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF10006  39E80D            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF10009  6101              cmp     #0, r1
  FFF1000B  2055              beq.b   loc_FFF10060  ; XREF OUT: 0xFFF10060:loc_FFF10060
  FFF1000D  05281D00          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF10011  6101              cmp     #0, r1
  FFF10013  15                beq.s   loc_FFF10018  ; XREF OUT: 0xFFF10018:loc_FFF10018
  FFF10014  04271A00          bra.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
loc_FFF10018:
  ; XREF IN: 0xFFF10013(Code_Near_Jump)
  FFF10018  6611              mov.l   #1, r1
  FFF1001A  05D91401          bsr.a   sub_FFF214F3  ; XREF OUT: 0xFFF214F3:sub_FFF214F3
  FFF1001E  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF10024  C751CF            mov.b   r1, 0CFh[r5]
  FFF10027  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF1002D  F457              btst    #7, [r5].b
  FFF1002F  FCDB52            scgeu.l r5
  FFF10032  6040              sub     #4, sp
  FFF10034  C305              mov.b   r5, 4+var_4[sp]
  FFF10036  FB52598D0000      mov.l   #byte_8D59, r5  ; XREF OUT: 0x00008D59:byte_8D59
  FFF1003C  5854              movu.b  [r5], r4
  FFF1003E  FB129EC10000      mov.l   #byte_C19E, r1  ; XREF OUT: 0x0000C19E:byte_C19E
  FFF10044  7543FF            mov.l   #-1, r3
  FFF10047  6612              mov.l   #1, r2
  FFF10049  3942FE            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF1004C  6240              add     #4, sp
  FFF1004E  6101              cmp     #0, r1
  FFF10050  200D              beq.b   loc_FFF1005D  ; XREF OUT: 0xFFF1005D:loc_FFF1005D
  FFF10052  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF10058  F056              bset    #6, [r5].b
  FFF1005A  F054              bset    #4, [r5].b
  FFF1005C  02                rts
loc_FFF1005D:
  ; XREF IN: 0xFFF10050(Code_Near_Jump)
  FFF1005D  3888F3            bra.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF10060:
  ; XREF IN: 0xFFF0FFF4(Code_Near_Jump), 0xFFF0FFFC(Code_Near_Jump), 0xFFF1000B(Code_Near_Jump)
  FFF10060  02                rts
