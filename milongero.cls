% Plantilla desarrollada por Sebastián Berrueta para optimizar la estructura y presentación
% de documentos en (Xe)LaTeX, adaptada a sus necesidades personales y profesionales.
%
% Uso exclusivo del autor. Queda prohibida su copia, distribución o modificación sin autorización.
%
% Para consultas o solicitudes de adaptación, contactarse con:
% Sebastián Berrueta
% Maldonado, Uruguay
% correo: sebastian@berrueta.uy

%% ----------------------------------------------------------------------
%%    Configurando la clase, paquetes principales y definiciones básicas
%% ----------------------------------------------------------------------

%% La clase se basa en la clase predeterminada book y las opciones se pasarán
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{milongero}[06-09-2025 v1.7.4 Clase de Informe con uso especifico de Berrueta]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}

% Variables para almacenar las opciones de fuente e interlineado
\def\milongero@font@choice{default}
\def\milongero@spacing{1}

% Opciones para fuentes
\DeclareOption{satoshi}{\def\milongero@font@choice{satoshi}}
\DeclareOption{charis}{\def\milongero@font@choice{charis}}
\DeclareOption{arial}{\def\milongero@font@choice{arial}}

% Opciones para interlineado
\DeclareOption{spacing=1}{\def\milongero@spacing{1}}
\DeclareOption{spacing=1.5}{\def\milongero@spacing{1.5}}
\DeclareOption{spacing=2}{\def\milongero@spacing{2}}

\ProcessOptions

%% Save the class path early, before any other packages change \@filef@und
\edef\milongerorawpath{\@filef@und}

\LoadClass[12pt,oneside]{book}

%% Paquetes principales en el documento
\RequirePackage{mathtools}  % Herramientas matemáticas para usar con amsmath
\RequirePackage{amssymb}    % Colección extendida de símbolos
\RequirePackage{siunitx}    % Paquete completo para unidades (SI)
\RequirePackage{amsthm}

\RequirePackage{tabularx}   % Tablas con columnas de ancho ajustable
\RequirePackage{booktabs}   % Tablas de calidad de publicación
\RequirePackage{longtable}  % Permitir que las tablas fluyan sobre los límites de página
\RequirePackage{multirow}   % Crear celdas de tabla que abarquen múltiples filas

\RequirePackage{graphicx}   % Soporte mejorado para imágenes
\RequirePackage{float}      % Interfaz mejorada para objetos flotantes
\RequirePackage[labelfont=bf,justification=centering,footnotesize]{caption} % Títulos
\RequirePackage{subcaption} % Soporte para subtítulos
\RequirePackage{pdfpages}   % Incluir documentos PDF

\RequirePackage[pdfusetitle,hidelinks]{hyperref} % Soporte extenso para hipertexto
\RequirePackage[noabbrev]{cleveref} % Referenciación cruzada inteligente
\RequirePackage{xcolor}     % Extensiones de color independientes del controlador
\RequirePackage{tikz}       % Crear gráficos PostScript y PDF
\RequirePackage{xspace}     % Definir comandos que parecen no consumir espacios
\RequirePackage{microtype}  % Refinamientos hacia la perfección tipográfica

\RequirePackage{geometry}   % Personalizar dimensiones del documento
\RequirePackage{titlesec}   % Seleccionar títulos alternativos de sección
\RequirePackage{titletoc}   % Encabezados alternativos para el índice
\RequirePackage{fancyhdr}   % Control de encabezados y pies de página
\RequirePackage{enumitem}   % Control del diseño de itemize, enumerate, description
\RequirePackage{etoolbox}   % Herramientas de programación
\RequirePackage{iftex}      % Agrega declaraciones if-else para soportar múltiples compiladores
\RequirePackage{datetime}   % Cambiar el formato de \today
\RequirePackage{lastpage}
\RequirePackage{orcidlink}
\RequirePackage{fix-cm}
\RequirePackage{mdframed}
\RequirePackage{setspace}   % Para gestionar el interlineado
\RequirePackage{xstring}    % Para manipulación de strings

\tracinglostchars=2

%% Obtener el directorio relativo de la clase
\StrDel{\milongerorawpath}{"}[\milongerounquoted]
\StrDel{\milongerounquoted}{ }[\milongerounquoted]
\StrGobbleRight{\milongerounquoted}{13}[\milongerodir]

\IfStrEq{\milongerodir}{}{%
  \def\milongerodir{./}%
}{}%

%% Establecer comandos para el subtítulo, materia, afiliación, imagen de portada, tabla de autores
\newcommand*{\subtitle}[1]{\def\@subtitle{#1}}
\newcommand*{\subject}[1]{\def\@subject{#1}}
\newcommand*{\institucion}[1]{\def\@institucion{#1}}
\newcommand*{\coverimage}[1]{\def\@coverimage{#1}}
\newcommand*{\covertable}[1]{\def\@covertable{#1}}
\newcommand*{\myinstitution}{\@institucion}
\newcommand{\profesor}[1]{\def\myprofesor{#1}}
\newcommand{\fechaentrega}[1]{\def\myfechaentrega{#1}}

%% Escalar los márgenes para que sean ligeramente más pequeños que el predeterminado (.7)
\geometry{a4paper,hscale=0.75,vscale=0.8}

%%COLORES
\definecolor{ColorA}{HTML}{FFB20F} % Color dorado
\definecolor{ColorB}{HTML}{0FFF96} % Color verde claro
\definecolor{ColorC}{HTML}{BD0FFF} % Color morado
\definecolor{title}{HTML}{FFB20F}  % Color para el título en la portada

%% ----------------------------------------------------------------------
%%    Configurando las fuentes
%% ----------------------------------------------------------------------

\ifPDFTeX
    %% Con pdfLaTeX, usar Palatino como fuente principal y Roboto Slab como fuentes de títulos
    \RequirePackage[T1]{fontenc}  % Seleccionar codificación de fuente T1
    \RequirePackage{newpxtext}    % Fuente similar a Palatino
    \RequirePackage{newpxmath}    % ...con soporte para matemáticas

    \newcommand{\titlestyle}{\fontfamily{RobotoSlab-TLF}\fontseries{light}\selectfont}
    \newcommand{\largetitlestyle}{\fontfamily{RobotoSlab-TLF}\fontseries{thin}\selectfont}
\else
    %% Si XeLaTeX o LuaLaTeX, configurar fuentes según la opción seleccionada
    \RequirePackage[no-math]{fontspec}

    %% Configurar la fuente principal según la opción
    \ifstrequal{\milongero@font@choice}{satoshi}{
        \setmainfont[
            Path = \milongerodir fonts/Satoshi/,
            Extension = .otf,
            UprightFont = *-Regular,
            BoldFont = *-Bold,
            ItalicFont = *-Italic,
            BoldItalicFont = *-BoldItalic,
        ]{Satoshi}

        \setsansfont[
            Path = \milongerodir fonts/Satoshi/,
            Extension = .otf,
            ItalicFont = Satoshi-Italic
        ]{Satoshi-Italic}
    }{
    \ifstrequal{\milongero@font@choice}{charis}{
        \setmainfont[
            Path = \milongerodir fonts/Charis_SIL/,
            Extension = .ttf,
            UprightFont = *-Regular,
            BoldFont = *-Bold,
            ItalicFont = *-Italic,
            BoldItalicFont = *-BoldItalic,
        ]{CharisSIL}

        \setsansfont[
            Path = \milongerodir fonts/Charis_SIL/,
            Extension = .ttf,
            ItalicFont = CharisSIL-Italic
        ]{CharisSIL-Italic}
    }{
    \ifstrequal{\milongero@font@choice}{arial}{
        % Fallback para evitar errores si no está Arial.
        \setmainfont{Arial}
        \setsansfont{Arial}
    }{
        %% Fuente por defecto (Charis SIL)
        \setmainfont[
            Path = \milongerodir fonts/Charis_SIL/,
            Extension = .ttf,
            UprightFont = *-Regular,
            BoldFont = *-Bold,
            ItalicFont = *-Italic,
            BoldItalicFont = *-BoldItalic,
        ]{CharisSIL}

        \setsansfont[
            Path = \milongerodir fonts/Charis_SIL/,
            Extension = .ttf,
            ItalicFont = CharisSIL-Italic
        ]{CharisSIL-Italic}
    }}} % Cierra los tres ifstrequal

    %% Configurar otras fuentes
    \setmathsf[
        Path = \milongerodir fonts/Satoshi/,
        Extension = .otf,
        UprightFont = *-Regular
    ]{Satoshi}

    %\setmathtt{Arial} % No está incluida localmente, puede fallar si no está instalada.

    \newfontfamily\titlestyle[
        Path = \milongerodir fonts/Cabinet/,
        Extension = .otf,
        BoldFont = CabinetGrotesk-Bold
    ]{CabinetGrotesk-Medium}

    \newfontfamily\largetitlestyle[
        Path = \milongerodir fonts/Cabinet/,
        Extension = .otf,
    ]{CabinetGrotesk-Regular}

    \newfontfamily\gloentrance[
        Path = \milongerodir fonts/Cabinet/,
        Extension = .otf,
    ]{CabinetGrotesk-Bold}

    \renewcommand{\UrlFont}{\sffamily \fontsize{9}{11}\selectfont}
\fi

%% ----------------------------------------------------------------------
%% Configurando el interlineado
%% ----------------------------------------------------------------------

%% Aplicar el interlineado seleccionado
\ifnum\milongero@spacing=1
    \singlespacing
\else\ifnum\milongero@spacing=15
    \onehalfspacing
\else\ifnum\milongero@spacing=2
    \doublespacing
\else
    \triplespacing % Por defecto
\fi\fi\fi

%% ----------------------------------------------------------------------
%% Formateando los títulos y el índice
%% ----------------------------------------------------------------------

%% Formatear los títulos de capítulo y el espaciado
\titleformat{\chapter}[display]
    {\flushright}
    {\fontsize{96}{96}\selectfont\largetitlestyle\thechapter}
    {0pt}
    {\Huge\titlestyle}
\titlespacing*{\chapter}{0pt}{0pt}{2\baselineskip}

%% Formatear los títulos de sección y el espaciado
\titleformat{\section}
    {\Large\titlestyle\bfseries}
    {\thesection.}
    {5pt}
    {}
\titlespacing*{\section}{0pt}{\baselineskip}{0pt}

%% Formatear los títulos de subsección y el espaciado
\titleformat{\subsection}
    {\large\titlestyle\bfseries}
    {\thesubsection.}
    {5pt}
    {}
\titlespacing*{\subsection}{0pt}{\baselineskip}{2pt}

%%imetic
%% Formatear los títulos de subsubsección y el espaciado
\titleformat{\subsubsection}
    {\titlestyle\bfseries}
    {\thesection}
    {5pt}
    {}
\titlespacing*{\subsubsection}{0pt}{\bigskipamount}{0pt}

%% Reducir el espacio vertical entre capítulos en el
%% Reducir el espacio vertical entre capítulos en el índice
\dottedcontents{chapter}[1.5em]{\vspace{0.5\baselineskip}\bfseries}{1.5em}{0pt}

%% ----------------------------------------------------------------------
%% Formateando el encabezado y pie de página
%% ----------------------------------------------------------------------

%% Formatear el encabezado y pie de página de las páginas 'plain'
\fancypagestyle{plain}{%
    \fancyhf{} % Limpia los encabezados y pies de página
    \renewcommand{\headrulewidth}{0pt}
    \rfoot{\titlestyle Página \thepage}
    \renewcommand{\footrulewidth}{0.4pt}
    \renewcommand{\footrule}{%
      \hfill
      \rule{0.2\textwidth}{\footrulewidth}%
    }
}

%% Formatear el encabezado y pie de página de las páginas 'fancy' (basado en la opción twoside)
\if@twoside
    \fancyhf{}
    \fancyhead[LE,RO]{\titlestyle\thepage}
    \fancyhead[RE]{\titlestyle\nouppercase{\leftmark}}
    \fancyhead[LO]{\titlestyle\nouppercase{\rightmark}}
    \RequirePackage{emptypage} % Eliminar encabezado y pie de página en páginas vacías
\else
    \fancyhf{}
    \fancyhead[L]{\titlestyle\nouppercase{\rightmark}}
    \rfoot{\titlestyle Página \thepage}
    \renewcommand{\footrulewidth}{0.4pt}
    \renewcommand{\footrule}{%
      \hfill
      \rule{0.2\textwidth}{\footrulewidth}%
    }
\fi

\pagestyle{fancy} % Establecer los valores predeterminados del paquete y los cambios adicionales como estilo

%% ----------------------------------------------------------------------
%% Configurando el comando \makecover para la página de portada
%% ----------------------------------------------------------------------

\newcommand*{\makecover}{
    %% Usar la biblioteca Tikz positioning y limpiar el encabezado y pie de página
    \usetikzlibrary{positioning}
    \thispagestyle{empty}

    %% Construir la página de portada con Tikz
    \begin{tikzpicture}[overlay,remember picture]

        %% Agregar la imagen de portada
        \node[above=0,inner sep=0] at (current page.south) {%
            \includegraphics[width=\paperwidth]{\@coverimage}};

        \node[rotate=270,below left=70mm and 3mm] at (current page.east) {%
        \parbox{10cm}{%
            \begin{center}
            \ifdefvoid{\@subject}{}{\color{white}\titlestyle\@subject\\[1ex]}%
            \ifdefvoid{\@institucion}{}{\color{white}\titlestyle\@institucion}%
            \end{center}
            }
        };

        %% Agregar el logo en la parte inferior izquierda
        \node[above right=10mm] at (current page.south west) {%
            \includegraphics[width=0.35\linewidth]{\milongerodir figures/logo-white.pdf}};

        %% Agregar el banner con el título, subtítulo, materia y autor(es)
        \node[below=2cm,fill=black!85,minimum width={\paperwidth},inner ysep=25pt,opacity=0.6,text opacity=1] at (current page.north) {%
            \begin{minipage}{0.9\paperwidth}
                %% Formatear y agregar el título
                \color{title}\raggedright\largetitlestyle\fontsize{50}{50}\selectfont%
                    \@title \\[0.5ex]
                %% Formatear y agregar (opcional) subtítulo
                \color{white}\titlestyle\fontsize{22}{22}\selectfont%
                    \ifdefvoid{\@subtitle}{}{\@subtitle \\[2.5ex]}%
                %% Formatear y agregar autor o tabla de autores
                \largetitlestyle\fontsize{24}{24}\selectfont%
                    \ifdefvoid{\@covertable}{Autor: \hspace{-0.08em}\@author}{\@covertable}\\[-1ex]
                %% Formatear y agregar profesor
                \ifdefvoid{\myprofesor}{}{\largetitlestyle\fontsize{22}{22}\selectfont%
                    \vspace{1.5ex}\myprofesor \\[1.5ex]}
            \end{minipage}};

    \end{tikzpicture}
    \newpage
}

%% ----------------------------------------------------------------------
%% Configurando los listings
%% ----------------------------------------------------------------------

\RequirePackage{listings} % Tipografía de listados de código fuente

\lstset{
  basicstyle=\ttfamily\footnotesize,  % Estilo de la fuente que se usa para el código
  backgroundcolor=\color{gray!10},    % Color de fondo
  keywordstyle=\color{red!75!black},  % Estilo de palabras clave
  stringstyle=\color{green!40!black}, % Estilo de cadenas
  commentstyle=\color{blue!30!black}, % Estilo de comentarios
  numbers=left,                       % Agregar números de línea a la izquierda
  numbersep=5pt,                      % Disminuir la distancia entre números de línea y código
  numberstyle=\tiny,                  % Estilo de números de línea
  breaklines=true,                    % Romper líneas automáticamente
}

%% ----------------------------------------------------------------------
%% Nuevo entorno "defin"
%% ----------------------------------------------------------------------

% Definir color personalizado (opcional)
\colorlet{definbg}{ColorA!20!white} % Color de fondo más claro (20% ColorA, 80% blanco)

% Crear entorno de definición enmarcado
\newmdenv[
  backgroundcolor=definbg,
  linecolor=ColorA,
  linewidth=1pt,
  roundcorner=5pt,
  skipabove=10pt,
  skipbelow=10pt
]{defin}
