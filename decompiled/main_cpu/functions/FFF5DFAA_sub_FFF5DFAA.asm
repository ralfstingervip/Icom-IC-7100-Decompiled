; ============================================================================
; Function: sub_FFF5DFAA
; Address:  0xFFF5DFAA - 0xFFF5DFEC (size=66 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F6E2 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF613DD (sub_FFF613DD) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
;   -> 0xFFF6149E (sub_FFF6149E) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Jump]
; ============================================================================

sub_FFF5DFAA:
  ; XREF IN: 0xFFF5F6E2(Code_Near_Call)
  FFF5DFAA  7EA6              push.l  r6
  FFF5DFAC  FB621C150000      mov.l   #byte_151C, r6  ; XREF OUT: 0x0000151C:byte_151C
  FFF5DFB2  EF61              mov.l   r6, r1
  FFF5DFB4  3946EE            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5DFB7  FB4210150000      mov.l   #byte_1510, r4  ; XREF OUT: 0x00001510:byte_1510
  FFF5DFBD  E44603            mov.l   [r4], 0Ch[r6]
  FFF5DFC0  FB52A8140000      mov.l   #byte_14A8, r5  ; XREF OUT: 0x000014A8:byte_14A8
  FFF5DFC6  EC52              mov.l   [r5], r2
  FFF5DFC8  EF63              mov.l   r6, r3
  FFF5DFCA  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5DFD0  390D34            bsr.w   sub_FFF613DD  ; XREF OUT: 0xFFF613DD:sub_FFF613DD
  FFF5DFD3  754244            mov.l   #44h, r2 ; 'D'
  FFF5DFD6  3988EF            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5DFD9  EF62              mov.l   r6, r2
  FFF5DFDB  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5DFE1  39BD34            bsr.w   sub_FFF6149E  ; XREF OUT: 0xFFF6149E:sub_FFF6149E
  FFF5DFE4  754244            mov.l   #44h, r2 ; 'D'
  FFF5DFE7  7EB6              pop     r6
  FFF5DFE9  3875EF            bra.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
