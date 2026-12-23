; ============================================================================
; Function: sub_FFF55E08
; Address:  0xFFF55E08 - 0xFFF55E6A (size=98 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF31780 (sub_FFF316AD) [Code_Near_Call]
;   <- 0xFFF55B2D (sub_FFF55AF7) [Code_Near_Call]
;   <- 0xFFF55D12 (sub_FFF55D02) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5BBD1 (sub_FFF5BBD1) [Code_Near_Call]
;   -> 0xFFF5CBFC (sub_FFF5CBFC) [Code_Near_Call]
; ============================================================================

sub_FFF55E08:
  ; XREF IN: 0xFFF31780(Code_Near_Call), 0xFFF55B2D(Code_Near_Call), 0xFFF55D12(Code_Near_Call)
  FFF55E08  7EA6              push.l  r6
  FFF55E0A  7100D8            add     #-28h, sp, sp
  FFF55E0D  EF16              mov.l   r1, r6
  FFF55E0F  EF01              mov.l   sp, r1
  FFF55E11  5B22              movu.b  r2, r2
  FFF55E13  5B33              movu.b  r3, r3
  FFF55E15  05BC5D00          bsr.a   sub_FFF5BBD1  ; XREF OUT: 0xFFF5BBD1:sub_FFF5BBD1
  FFF55E19  710120            add     #28h+var_8, sp, r1
  FFF55E1C  710208            add     #28h+var_20, sp, r2
  FFF55E1F  6633              mov.l   #3, r3
  FFF55E21  7F8F              smovf
  FFF55E23  710123            add     #28h+var_5, sp, r1
  FFF55E26  71020B            add     #28h+var_1D, sp, r2
  FFF55E29  6633              mov.l   #3, r3
  FFF55E2B  7F8F              smovf
  FFF55E2D  FB5238C30000      mov.l   #byte_C338, r5  ; XREF OUT: 0x0000C338:byte_C338
  FFF55E33  DC55              mov.w   [r5], r5
  FFF55E35  6355              mul     #5, r5
  FFF55E37  6040              sub     #4, sp
  FFF55E39  D305              mov.w   r5, 2Ch+var_2C[sp]
  FFF55E3B  710427            add     #2Ch+var_5, sp, r4
  FFF55E3E  710324            add     #2Ch+var_8, sp, r3
  FFF55E41  71020F            add     #2Ch+var_1D, sp, r2
  FFF55E44  71010C            add     #2Ch+var_20, sp, r1
  FFF55E47  05B56D00          bsr.a   sub_FFF5CBFC  ; XREF OUT: 0xFFF5CBFC:sub_FFF5CBFC
  FFF55E4B  6240              add     #4, sp
  FFF55E4D  B28D              movu.b  28h+var_1D[sp], r5
  FFF55E4F  755599            cmp     #-67h, r5
  FFF55E52  210C              bne.b   loc_FFF55E5E  ; XREF OUT: 0xFFF55E5E:loc_FFF55E5E
  FFF55E54  710108            add     #28h+var_20, sp, r1
  FFF55E57  6633              mov.l   #3, r3
  FFF55E59  754299            mov.l   #-67h, r2
  FFF55E5C  7F88              sstr.b
loc_FFF55E5E:
  ; XREF IN: 0xFFF55E52(Code_Near_Jump)
  FFF55E5E  EF61              mov.l   r6, r1
  FFF55E60  EF02              mov.l   sp, r2
  FFF55E62  75431F            mov.l   #1Fh, r3
  FFF55E65  7F8F              smovf
  FFF55E67  3F660B            rtsd    #2Ch, r6-r6
