; ============================================================================
; Function: sub_FFF07324
; Address:  0xFFF07324 - 0xFFF0735C (size=56 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF076EC (sub_FFF076D6) [Code_Near_Call]
;   <- 0xFFF078BD (sub_FFF07847) [Code_Near_Call]
;   <- 0xFFF0A128 (sub_FFF0A0F0) [Code_Near_Call]
;   <- 0xFFF0A13B (sub_FFF0A0F0) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1AAD3 (sub_FFF1AAD3) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF1A9AD (sub_FFF1A9AD) [Code_Near_Call]
;   -> 0xFFF0E540 (sub_FFF0E540) [Code_Near_Call]
; ============================================================================

sub_FFF07324:
  ; XREF IN: 0xFFF076EC(Code_Near_Call), 0xFFF078BD(Code_Near_Call), 0xFFF0A128(Code_Near_Call), 0xFFF0A13B(Code_Near_Call)
  FFF07324  6E67              pushm   r6-r7
  FFF07326  6652              mov.l   #5, r2
  FFF07328  EF17              mov.l   r1, r7
  FFF0732A  05A93701          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF0732E  6606              mov.l   #0, r6
  FFF07330  6101              cmp     #0, r1
  FFF07332  2025              beq.b   loc_FFF07357  ; XREF OUT: 0xFFF07357:loc_FFF07357
  FFF07334  FB222382F9FF      mov.l   #unk_FFF98223, r2  ; XREF OUT: 0xFFF98223:unk_FFF98223
  FFF0733A  6653              mov.l   #5, r3
  FFF0733C  EF71              mov.l   r7, r1
  FFF0733E  05BD4207          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF07342  6101              cmp     #0, r1
  FFF07344  2A13              bgt.b   loc_FFF07357  ; XREF OUT: 0xFFF07357:loc_FFF07357
  FFF07346  EF71              mov.l   r7, r1
  FFF07348  05653601          bsr.a   sub_FFF1A9AD  ; XREF OUT: 0xFFF1A9AD:sub_FFF1A9AD
  FFF0734C  EF16              mov.l   r1, r6
  FFF0734E  05F27100          bsr.a   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF07352  7C71              btst    #7, r1
  FFF07354  13                beq.s   loc_FFF07357  ; XREF OUT: 0xFFF07357:loc_FFF07357
  FFF07355  6606              mov.l   #0, r6
loc_FFF07357:
  ; XREF IN: 0xFFF07332(Code_Near_Jump), 0xFFF07344(Code_Near_Jump), 0xFFF07354(Code_Near_Jump)
  FFF07357  EF61              mov.l   r6, r1
  FFF07359  3F6702            rtsd    #8, r6-r7
