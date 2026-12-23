; ============================================================================
; Function: sub_FFF0752D
; Address:  0xFFF0752D - 0xFFF07582 (size=85 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF077AE (sub_FFF076D6) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF1ABEE (sub_FFF1ABEE) [Code_Near_Call]
;   -> 0xFFF1AAD3 (sub_FFF1AAD3) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF1A9AD (sub_FFF1A9AD) [Code_Near_Call]
;   -> 0xFFF3F409 (sub_FFF3F409) [Code_Near_Call]
; ============================================================================

sub_FFF0752D:
  ; XREF IN: 0xFFF077AE(Code_Near_Call)
  FFF0752D  7EA6              push.l  r6
  FFF0752F  7100F0            add     #-10h, sp, sp
  FFF07532  EF12              mov.l   r1, r2
  FFF07534  710103            add     #10h+var_D, sp, r1
  FFF07537  6633              mov.l   #3, r3
  FFF07539  05B53601          bsr.a   sub_FFF1ABEE  ; XREF OUT: 0xFFF1ABEE:sub_FFF1ABEE
  FFF0753D  F80400            mov.b   #0, 10h+var_10[sp]
  FFF07540  3C0400            mov.b   #0, 10h+var_C[sp]
  FFF07543  EF01              mov.l   sp, r1
  FFF07545  6652              mov.l   #5, r2
  FFF07547  058C3501          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF0754B  3C0801            mov.b   #1, 10h+var_8[sp]
  FFF0754E  6101              cmp     #0, r1
  FFF07550  202B              beq.b   loc_FFF0757B  ; XREF OUT: 0xFFF0757B:loc_FFF0757B
  FFF07552  FB222882F9FF      mov.l   #unk_FFF98228, r2  ; XREF OUT: 0xFFF98228:unk_FFF98228
  FFF07558  EF01              mov.l   sp, r1
  FFF0755A  6653              mov.l   #5, r3
  FFF0755C  059F4007          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF07560  6101              cmp     #0, r1
  FFF07562  2A19              bgt.b   loc_FFF0757B  ; XREF OUT: 0xFFF0757B:loc_FFF0757B
  FFF07564  EF01              mov.l   sp, r1
  FFF07566  05473401          bsr.a   sub_FFF1A9AD  ; XREF OUT: 0xFFF1A9AD:sub_FFF1A9AD
  FFF0756A  EF16              mov.l   r1, r6
  FFF0756C  6601              mov.l   #0, r1
  FFF0756E  059B7E03          bsr.a   sub_FFF3F409  ; XREF OUT: 0xFFF3F409:sub_FFF3F409
  FFF07572  4716              cmp     r1, r6
  FFF07574  2407              bgtu.b  loc_FFF0757B  ; XREF OUT: 0xFFF0757B:loc_FFF0757B
  FFF07576  A08E              mov.l   r6, 10h+var_4[sp]
  FFF07578  3C0800            mov.b   #0, 10h+var_8[sp]
loc_FFF0757B:
  ; XREF IN: 0xFFF07550(Code_Near_Jump), 0xFFF07562(Code_Near_Jump), 0xFFF07574(Code_Near_Jump)
  FFF0757B  A881              mov.l   10h+var_8[sp], r1
  FFF0757D  A88A              mov.l   10h+var_4[sp], r2
  FFF0757F  3F6605            rtsd    #14h, r6-r6
